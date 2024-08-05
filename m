From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Mon, 05 Aug 2024 13:53:21 +0000
Message-ID: <314998.rc1704158724@nixpkgs.nixlore.dev>
In-Reply-To: <314998.rc1701944214@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.rc1701944214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1704158724
X-GitHub-Login: jcaesar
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

> Adding pcre2 to nativeBuildInputs fixes it for me, but I think it's a bug that this is required. Looking some more…

Uff, I thought I had tried that. I think that's good enough for this PR?

Thank you very much for looking this deep.
