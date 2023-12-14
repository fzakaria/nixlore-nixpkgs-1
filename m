From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Thu, 14 Dec 2023 12:34:08 +0000
Message-ID: <272029.rc1426662395@nixpkgs.nixlore.dev>
In-Reply-To: <272029.rc1426652109@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev> <272029.rc1426652109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#discussion_r1426662395
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix b/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchFromGitHub, kernel }:
> +kernel.stdenv.mkDerivation {

Kernel modules should be built with the stdenv that the kernel itself was built with. Otherwise, it might lead to weird problems. I think we're not very consistent about this though.
