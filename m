From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Sat, 23 Mar 2024 17:35:28 +0000
Message-ID: <288072.rc1536666803@nixpkgs.nixlore.dev>
In-Reply-To: <288072.rc1535172551@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.rc1535172551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1536666803
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -48,38 +49,44 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p $out/share/86Box
> +    ln -s ${finalAttrs.passthru.roms} $out/share/86Box/roms
> +  '');
>  
>    # Some libraries are loaded dynamically, but QLibrary doesn't seem to search
>    # the runpath, so use a wrapper instead.
> -  postFixup = let
> +  preFixup = let

> I did it with the first commit

Please separate the changes into different commits.
