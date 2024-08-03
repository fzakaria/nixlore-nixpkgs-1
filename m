From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Sat, 03 Aug 2024 13:46:32 +0000
Message-ID: <314998.rc1702775896@nixpkgs.nixlore.dev>
In-Reply-To: <314998.rc1701944214@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.rc1701944214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1702775896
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

> which IIRC is expensive

TIL. I was just imitating the [binfmt module here](https://github.com/NixOS/nixpkgs/blob/ef6a56e11f41625d0259a86db2da07f66119f192/nixos/modules/system/boot/binfmt.nix#L32).

I poked around a bit, and from what I found, I think it's nicer to not set a target list at all (static or `lib.platforms.linux`) and let qemu build all `*-user` targets.

This has "three" advantages
* It lessens the "options are complex" problem
* If Qemu does add a target, that'll automatically be included 
* If bsd ever builds, that'll have the correct target list

But it also has two wrinkles
* The build output gets a bit large, 121 MB instead of 37
* Hexagon needs excluding, for reasons I don't fully understand
