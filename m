From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen: init at 6.2.2501
Date: Fri, 07 Mar 2025 03:31:40 +0000
Message-ID: <387788.rc1984396331@nixpkgs.nixlore.dev>
In-Reply-To: <387788@nixpkgs.nixlore.dev>
References: <387788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387788#discussion_r1984396331
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/inherit-env-pythonpath.patch b/pkgs/by-name/ne/netgen/inherit-env-pythonpath.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/python/CMakeLists.txt
> ++++ b/python/CMakeLists.txt
> +@@ -43,7 +43,7 @@ else()
> +   else()
> +   message("-- Found pybind11-stubgen version: ${stubgen_version}")
> +   install(CODE "\
> +-  set(ENV{PYTHONPATH} ${CMAKE_INSTALL_PREFIX}/${NG_INSTALL_DIR_PYTHON})\n \
> ++  set(ENV{PYTHONPATH} ${CMAKE_INSTALL_PREFIX}/${NG_INSTALL_DIR_PYTHON}:$ENV{PYTHONPATH})\n \

Or just use `substituteInPlace`?
