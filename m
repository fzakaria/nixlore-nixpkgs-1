From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix plugins.addPlugins
Date: Wed, 18 Jun 2025 19:21:35 +0000
Message-ID: <417186.rc2155340417@nixpkgs.nixlore.dev>
In-Reply-To: <417186.rc2154694647@nixpkgs.nixlore.dev>
References: <417186@nixpkgs.nixlore.dev> <417186.rc2154694647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417186#discussion_r2155340417
X-GitHub-Login: JohnRTitor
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

Yep, I am just gonna go ahead and merge this. Would be nice to get those changes in a next PR.
