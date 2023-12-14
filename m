From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Thu, 14 Dec 2023 12:51:40 +0000
Message-ID: <272029.rc1426680129@nixpkgs.nixlore.dev>
In-Reply-To: <272029.rc1426676052@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev> <272029.rc1426676052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#discussion_r1426680129
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -182,6 +182,8 @@ in {
>        kernelPatches = [
>          kernelPatches.bridge_stp_helper
>          kernelPatches.request_key_helper
> +        kernelPatches.rust-1-72-fix

To use the patches was the consensus in an earlier version of this PR. It was deemed less bad than having to package the matching rustc/bindgen for each kernel version. Given that they only patch Rust code, I would say it's ok.

The situation should be temporary and during 2024 all of the patching should go away.
