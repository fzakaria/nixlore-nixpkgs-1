From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conky: 1.19.6 -> 1.22.1, fix cross and docs, and modernize
Date: Mon, 19 May 2025 18:39:29 +0000
Message-ID: <400497.rc2096294399@nixpkgs.nixlore.dev>
In-Reply-To: <400497.rc2096256411@nixpkgs.nixlore.dev>
References: <400497@nixpkgs.nixlore.dev> <400497.rc2096256411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400497#discussion_r2096294399
X-GitHub-Login: uninsane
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

i just ran another 10 runs and only captured ~~_one_ failure~~ (**edit**: got a second failure with a few more builds): guess i was pretty (un?)lucky the first time around.

[here's](https://gist.github.com/uninsane/51bbee0e20a061a38f91b2c5407dcbfa) a full nix log for the failure, and then excerpts from two earlier failures that i happened to record. nix hashes will differ because i was forcing rebuilds by just incrementing some unused `env.BUILD_COUNT = "...";` attribute.
