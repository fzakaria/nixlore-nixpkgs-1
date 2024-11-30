From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.efa: init at 2.13.0
Date: Sat, 30 Nov 2024 09:14:35 +0000
Message-ID: <360347.rc1864174870@nixpkgs.nixlore.dev>
In-Reply-To: <360347.patch.ddcb770f0635@nixpkgs.nixlore.dev>
References: <360347@nixpkgs.nixlore.dev> <360347.patch.ddcb770f0635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360347#discussion_r1864174870
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/efa/cmake-fix-makefile.patch b/pkgs/os-specific/linux/efa/cmake-fix-makefile.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/config/efa.cmake
> ++++ b/config/efa.cmake
> +@@ -10,7 +10,7 @@ function(set_conf_tmp_dir prologue body)
> +   set(tmp_dir "tmp_${rand}")
> +   set(tmp_dir ${tmp_dir} PARENT_SCOPE)
> +   configure_file(${CMAKE_SOURCE_DIR}/config/main.c.in ${tmp_dir}/main.c @ONLY)
> +-  configure_file(${CMAKE_SOURCE_DIR}/config/Makefile ${tmp_dir} COPYONLY)
> ++  configure_file(${CMAKE_SOURCE_DIR}/config/Makefile ${tmp_dir} @ONLY)

@mrgolin same here -- unlike the other patch, I think this can be applied as-is, will submit it.
