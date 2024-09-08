From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tests: don't include switch-to-configuration in DUT by default
Date: Sun, 08 Sep 2024 11:40:02 +0000
Message-ID: <340445.rc1749199615@nixpkgs.nixlore.dev>
In-Reply-To: <340445.r2288515387@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev> <340445.r2288515387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445#discussion_r1749199615
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -245,6 +245,7 @@ if [[ -z $noBootLoader ]]; then
>      ln -sfn /proc/mounts "$mountPoint"/etc/mtab
>      export mountPoint
>      NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root "$mountPoint" -c "$(cat <<'EOF'
> +      set -e

This kind of scares me just for being a meaningful change to an important installation tool rather than something test‐oriented, would you object to splitting it out into another PR?
