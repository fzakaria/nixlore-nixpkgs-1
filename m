From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/gnome: update Qt package example
Date: Sat, 19 Oct 2024 03:30:17 +0000
Message-ID: <348646.rc1807175571@nixpkgs.nixlore.dev>
In-Reply-To: <348646.patch.e4248a839816@nixpkgs.nixlore.dev>
References: <348646@nixpkgs.nixlore.dev> <348646.patch.e4248a839816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348646#discussion_r1807175571
X-GitHub-Login: jtojnar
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

Do we need explicit `wrapProgram`? This omits e.g. libexecdir. There are quite a few instances of the existing code in the repo:

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+gappsWrapperArgs+qtWrapperArgs+&type=code&p=1
