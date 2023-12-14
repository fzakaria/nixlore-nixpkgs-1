From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Thu, 14 Dec 2023 13:29:37 +0000
Message-ID: <272029.rc1426720755@nixpkgs.nixlore.dev>
In-Reply-To: <272029.rc1426676052@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev> <272029.rc1426676052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#discussion_r1426720755
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -182,6 +182,8 @@ in {
>        kernelPatches = [
>          kernelPatches.bridge_stp_helper
>          kernelPatches.request_key_helper
> +        kernelPatches.rust-1-72-fix

> The situation should be temporary and during 2024 all of the patching should go away.

What is the source on that?
I want this to be merged, and I still think patches are the best idea (I wrote many of the patches for nixos-apple-silicon).
But since the linux kernel has its own fork of the alloc crate vendored in and requires very fine grained control, it will always use unstable features (which will not be stabilized so soon, or ever).
Having unstable features means the code is not generally forward-compatible.
I am not aware of a plan to change this, so I would be going in with the expectation that upgrading rust in the future is always going to involve tinkering with the kernel a bit (but I'm willing to do this / have been doing this in the last months).
