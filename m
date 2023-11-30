From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] In-kernel Rust on Linux (Optional)
Date: Thu, 30 Nov 2023 16:22:23 +0000
Message-ID: <271222.rc1410920506@nixpkgs.nixlore.dev>
In-Reply-To: <271222.patch.aad4a047a084@nixpkgs.nixlore.dev>
References: <271222@nixpkgs.nixlore.dev> <271222.patch.aad4a047a084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271222#discussion_r1410920506
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -459,6 +463,8 @@ in {
>  
>      facetimehd = callPackage ../os-specific/linux/facetimehd { };
>  
> +    rust-out-of-tree-module = if lib.versionAtLeast kernel.version "6.5" then callPackage ../os-specific/linux/rust-out-of-tree-module { } else null;

Note to self: This needs to check the kernel features instead.
