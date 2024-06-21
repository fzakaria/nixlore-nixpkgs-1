From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Fri, 21 Jun 2024 03:21:21 +0000
Message-ID: <307068.rc1648366987@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.2328731ad041@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.2328731ad041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1648366987
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -543,6 +552,11 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonOption "mount-path" "${lib.getOutput "mount" util-linux}/bin/mount")
>      (lib.mesonOption "umount-path" "${lib.getOutput "mount" util-linux}/bin/umount")
>  
> +    # SSH
> +    # Disabled for now until someone makes this work.
> +    (lib.mesonOption "sshconfdir" "no")
> +    (lib.mesonOption "sshdconfdir" "no")

# 👀 
[Interesting feature](https://www.freedesktop.org/software/systemd/man/devel/systemd-ssh-proxy.html).
