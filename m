From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] In-kernel Rust on Linux (Optional)
Date: Fri, 01 Dec 2023 11:28:29 +0000
Message-ID: <271222.rc1411977911@nixpkgs.nixlore.dev>
In-Reply-To: <271222.rc1411503500@nixpkgs.nixlore.dev>
References: <271222@nixpkgs.nixlore.dev> <271222.rc1411503500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271222#discussion_r1411977911
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -373,6 +373,18 @@ let
> [...]
> +    # Enables Rust support in the Linux kernel. This is currently not enabled by default, because it requires
> +    # patching the Linux kernel for the specific Rust toolchain in nixpkgs. These patches usually take a bit
> +    # of time to appear and this would hold up Linux kernel and Rust toolchain updates.
> +    #
> +    # Once Rust in the kernel has more users, we can reconsider enabling it by default.
> +    rust = optionalAttrs ((features.rust or false)
> +                          && versionAtLeast version "6.6"
> +                          && stdenv.hostPlatform.system == "x86_64-linux") {

Fixed.
