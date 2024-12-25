From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ananicy-cpp: patch to fix build on llvm_19
Date: Wed, 25 Dec 2024 14:56:38 +0000
Message-ID: <367927.rc1897396136@nixpkgs.nixlore.dev>
In-Reply-To: <367927.rc1897096426@nixpkgs.nixlore.dev>
References: <367927@nixpkgs.nixlore.dev> <367927.rc1897096426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367927#discussion_r1897396136
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
> @@ -16,7 +16,7 @@
>    withBpf ? true,
>  }:
>  
> -clangStdenv.mkDerivation (finalAttrs: {
> +llvmPackages.stdenv.mkDerivation (finalAttrs: {

Nothing, for some reason I thought `clangStdenv` was an alias of `llvmPackages.stdenv`.
