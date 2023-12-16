From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] Shim-based ISO image for Secure Boot
Date: Sat, 16 Dec 2023 18:13:22 +0000
Message-ID: <273567.rc1428878181@nixpkgs.nixlore.dev>
In-Reply-To: <273567.rc1428855288@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev> <273567.rc1428855288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567#discussion_r1428878181
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -37,6 +38,28 @@ let
>      )
>    ;
>  
> +  signFile = file: let
> +    name = baseNameOf file;
> +    signDrv = pkgs.runCommand "${name}-signed" { nativeBuildInputs = [ pkgs.buildPackages.sbsigntool ]; } ''

The splicing that allows (e.g.) sbsigntool to mean something different in `nativeBuildInputs` than it does in `buildInputs` is done by `callPackage` iirc, so you need to specify buildPackages when you're not in a `callPackage`d context (if you want cross to work).

https://nixos.org/manual/nixpkgs/stable/#ssec-cross-dependency-implementation
