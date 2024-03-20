From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 20 Mar 2024 02:26:45 +0000
Message-ID: <296284.rc1531450471@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1531288714@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1531288714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1531450471
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch
> @@ -0,0 +1,22 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

So yeah, it builds fine without it afaict. However, this looks sketch:
```
result/lib/libomptarget.so:
	linux-vdso.so.1 (0x0000ffff961b0000)
	libomp.so => /home/ross/ExpidusOS/nixpkgs/result/lib/libomp.so (0x0000ffff95ff0000)
	libLLVM.so.18.1 => /nix/store/vjshafmfx539lqhcpgf87sdpq7i1bdrg-llvm-18.1.1-lib/lib/libLLVM.so.18.1 (0x0000ffff8dfb0000)
	libdl.so.2 => /nix/store/zczdyq0xysvli139lf70i4dydvq6syhk-glibc-2.38-44/lib/libdl.so.2 (0x0000ffff8df80000)
	libstdc++.so.6 => /nix/store/x0nja6gd8pkwv9431dy2c1w5wycipxir-gcc-13.2.0-lib/lib/libstdc++.so.6 (0x0000ffff8dd20000)
	libm.so.6 => /nix/store/zczdyq0xysvli139lf70i4dydvq6syhk-glibc-2.38-44/lib/libm.so.6 (0x0000ffff8dc70000)
	libgcc_s.so.1 => /nix/store/x0nja6gd8pkwv9431dy2c1w5wycipxir-gcc-13.2.0-lib/lib/libgcc_s.so.1 (0x0000ffff8dc30000)
	libc.so.6 => /nix/store/zczdyq0xysvli139lf70i4dydvq6syhk-glibc-2.38-44/lib/libc.so.6 (0x0000ffff8da70000)
	/nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/ld-linux-aarch64.so.1 (0x0000ffff96178000)
	libffi.so.8 => /nix/store/ipvswqwv0rslqhni4gk0s11w42kzw7n1-libffi-3.4.6/lib/libffi.so.8 (0x0000ffff8da30000)
	librt.so.1 => /nix/store/zczdyq0xysvli139lf70i4dydvq6syhk-glibc-2.38-44/lib/librt.so.1 (0x0000ffff8da00000)
	libz.so.1 => /nix/store/1ch4q190znxnxdbqy278f73fs7834b5g-zlib-1.3.1/lib/libz.so.1 (0x0000ffff8d9c0000)
	libncursesw.so.6 => /nix/store/0d51qvm73z3gw6sdd9anzgr0l2ffaajr-ncurses-6.4/lib/libncursesw.so.6 (0x0000ffff8d930000)
	libxml2.so.2 => /nix/store/8bj9m4jhq1193db8xxmfax5jnsg1i5f8-libxml2-2.12.5/lib/libxml2.so.2 (0x0000ffff8d7c0000)
```
libomp.so should be referencing the nix path and not the result symlink imo.
