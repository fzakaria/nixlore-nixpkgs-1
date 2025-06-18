From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix plugins.addPlugins
Date: Wed, 18 Jun 2025 22:50:17 +0000
Message-ID: <417186.rc2155662498@nixpkgs.nixlore.dev>
In-Reply-To: <417186.rc2154694647@nixpkgs.nixlore.dev>
References: <417186@nixpkgs.nixlore.dev> <417186.rc2154694647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417186#discussion_r2155662498
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
> @@ -134,9 +134,9 @@ in
> [...]
>              done
>  
> -            for exe in $out/bin/${meta.mainProgram}*; do
> -              if [[ -x "$exe" ]]; then
> -                substituteInPlace $(realpath "$exe") --replace-warn '${ide.outPath}' $out
> +            for exe in $out/${rootDir}/bin/*; do
> +              if [ -x "$exe" ] && ( file "$exe" | grep -q 'text' ); then
> +                substituteInPlace "$exe" --replace-quiet '${ide}' $out

> Would be nice to get those changes in a next PR.

I had a quick look. The path relies on `loName` (i.e. `toLower productShort`), and neither `loName` nor `productShort` are exposed as attributes on the IDE packages (AFAICT).

So I think calculating the paths explicitly would require some additional passthrus or other refactoring.

TBH I don't see it as worth the effort; replacing one `$out` path with another is analogous to a lot of "fixup" stage hooks, such as shebang patching. Such hooks simply fix all occurrences of a problem, without really caring if no problems are found.

Maybe it'd be worth moving from the `build` phase to the `fixup` phase, but that's subjective and nit-picky :grin:
