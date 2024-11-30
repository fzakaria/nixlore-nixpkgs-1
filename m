From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.efa: init at 2.13.0
Date: Sat, 30 Nov 2024 09:13:15 +0000
Message-ID: <360347.rc1864174283@nixpkgs.nixlore.dev>
In-Reply-To: <360347.patch.ddcb770f0635@nixpkgs.nixlore.dev>
References: <360347@nixpkgs.nixlore.dev> <360347.patch.ddcb770f0635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360347#discussion_r1864174283
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/efa/cmake-fixups.patch b/pkgs/os-specific/linux/efa/cmake-fixups.patch
> @@ -0,0 +1,32 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt
> +index f30f7c4..471d6c8 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt

@mrgolin mind if I change this upstream? there is no way currently to provide `-DKERNEL_DIR=/path/to/modules/version/build` to the top-level CMakeLists.txt, it is hardcoded to always be rooted under /lib. 

But under NixOS that directory is expected to be under the nix store, (ie: `/nix/store/v4mj9kdrml07y8g1lpc02k0yxwf69y93-linux-6.12.1-dev/lib/modules/6.12.1/build/`) so this is necessary.
