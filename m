From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix plugins.addPlugins
Date: Wed, 18 Jun 2025 14:01:08 +0000
Message-ID: <417186.rc2154694647@nixpkgs.nixlore.dev>
In-Reply-To: <417186.patch.74e398442f2b@nixpkgs.nixlore.dev>
References: <417186@nixpkgs.nixlore.dev> <417186.patch.74e398442f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417186#discussion_r2154694647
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


```suggestion
                substituteInPlace "$exe" --replace-warn '${ide}' $out
```
warn should be the better choice, just in case anything goes wrong and we should know that it failed.
