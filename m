From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/gnome: update Qt package example
Date: Sat, 19 Oct 2024 03:44:02 +0000
Message-ID: <348646.rc1807177285@nixpkgs.nixlore.dev>
In-Reply-To: <348646.rc1807175571@nixpkgs.nixlore.dev>
References: <348646@nixpkgs.nixlore.dev> <348646.rc1807175571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348646#discussion_r1807177285
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
> @@ -184,21 +184,26 @@ python3.pkgs.buildPythonApplication {
> [...]
>  
> +  dontWrapQtApps = true;
>    dontWrapGApps = true;
>  
> -  # Arguments to be passed to `makeWrapper`, only used by qt5’s mkDerivation
>    preFixup = ''
> -    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    for program in $out/bin/*; do

I'll remove the `preFixup` phase and instead use something like this:

```nix
stdenv.mkDerivation {
  # ...
  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" "\${gappsWrapperArgs[@]}"]; 
  # ...
};
```
