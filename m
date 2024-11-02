From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: remove absolute path in desktop entry
Date: Sat, 02 Nov 2024 18:48:35 +0000
Message-ID: <348601.rc1826661682@nixpkgs.nixlore.dev>
In-Reply-To: <348601.rc1826604893@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev> <348601.rc1826604893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601#discussion_r1826661682
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
> @@ -236,7 +236,7 @@ stdenv.mkDerivation rec {
>  
>      # Fix the desktop link
>      substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace "/opt/${dir}/${pname}" $out/bin/${pname} \
> +      --replace-fail "/opt/${dir}/${pname}" ${meta.mainProgram} \

It's because the different variants of this package have different binary names, but I do agree that this isn't good. I can make a separate PR to fix this
