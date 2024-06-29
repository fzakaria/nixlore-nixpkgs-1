From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Sat, 29 Jun 2024 18:09:32 +0000
Message-ID: <280482.rc1659925335@nixpkgs.nixlore.dev>
In-Reply-To: <280482.rc1659919597@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev> <280482.rc1659919597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#discussion_r1659925335
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -25,6 +50,7 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      cd src
> +    python ./opencl_generate_dynamic_loader.py  # Update opencl_dynamic_loader.c

Done, but I should point out that running this script is a no-op when we haven't modified its source, and does not require providing additional OpenCL dependencies.
