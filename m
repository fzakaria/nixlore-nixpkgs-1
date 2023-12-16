From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] Shim-based ISO image for Secure Boot
Date: Sat, 16 Dec 2023 16:32:25 +0000
Message-ID: <273567.rc1428855288@nixpkgs.nixlore.dev>
In-Reply-To: <273567.patch.28eaa35589e6@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev> <273567.patch.28eaa35589e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567#discussion_r1428855288
X-GitHub-Login: SuperSandro2000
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

Unrelated to this PR: When would I need to use pkgs.buildPackages in nativeBuildInputs? I always thought that should be automatically be done.
