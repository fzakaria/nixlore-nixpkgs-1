From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Fri, 02 Aug 2024 14:40:25 +0000
Message-ID: <314998.rc1701944214@nixpkgs.nixlore.dev>
In-Reply-To: <314998.patch.451812fb8263@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.patch.451812fb8263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1701944214
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -5,45 +5,53 @@
> [...]
> -                    else null)
> +                    else if userOnly
> +                    then map (system: (lib.systems.elaborate { inherit system; }).qemuArch + "-linux-user") [
> +                      "aarch64-linux" "armv7l-linux"
> +                      "i386-linux" "x86_64-linux"
> +                      "powerpc-linux" "powerpc64-linux" "powerpc64le-linux"
> +                      "riscv32-linux" "riscv64-linux"
> +                    ] else null)

Since this is a static list anyway, why elaborate (which IIRC is expensive), rather than listing the QEMU names directly?  They're not very likely to change.
