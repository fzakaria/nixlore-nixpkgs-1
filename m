From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Fri, 22 Mar 2024 07:52:15 +0000
Message-ID: <288072.rc1535172551@nixpkgs.nixlore.dev>
In-Reply-To: <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1535172551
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

Another change that should be in a separate commit, as I asked before.
