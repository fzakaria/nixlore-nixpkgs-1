From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Sat, 29 Jun 2024 18:16:53 +0000
Message-ID: <280482.rc1659927432@nixpkgs.nixlore.dev>
In-Reply-To: <280482.rc1659919597@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev> <280482.rc1659919597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#discussion_r1659927432
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -25,6 +50,7 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      cd src
> +    python ./opencl_generate_dynamic_loader.py  # Update opencl_dynamic_loader.c

In nixpkgs, people have been wanting to move away from `lib.optional`, because, if you accidentally used `[ example ]` with it, you end up with nested lists instead of them merging together.
