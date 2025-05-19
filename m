From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conky: 1.19.6 -> 1.22.1, fix cross and docs, and modernize
Date: Mon, 19 May 2025 19:02:39 +0000
Message-ID: <400497.rc2096324332@nixpkgs.nixlore.dev>
In-Reply-To: <400497.rc2096256411@nixpkgs.nixlore.dev>
References: <400497@nixpkgs.nixlore.dev> <400497.rc2096256411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400497#discussion_r2096324332
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
> @@ -166,46 +159,48 @@ stdenv.mkDerivation rec {
> [...]
> -    ++ lib.optional wirelessSupport "-DBUILD_WLAN=ON"
> -    ++ lib.optional nvidiaSupport "-DBUILD_NVIDIA=ON"
> -    ++ lib.optional pulseSupport "-DBUILD_PULSEAUDIO=ON"
> -    ++ lib.optional journalSupport "-DBUILD_JOURNAL=ON";
> -
> -  # `make -f src/CMakeFiles/conky.dir/build.make src/CMakeFiles/conky.dir/conky.cc.o`:
> -  # src/conky.cc:137:23: fatal error: defconfig.h: No such file or directory
> -  enableParallelBuilding = false;

Yeah, in that case I'd start checking your hardware, it looks like something is failing on your end :(
