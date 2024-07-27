From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sat, 27 Jul 2024 09:02:12 +0000
Message-ID: <318226.rc1693925570@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1693925570
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

ok. back to option 2, the patched cmake with `NIXPKGS_CMAKE_PREFIX_PATH`. meson does pass thru env vars, despite what i said earlier. the following meson patch makes `wl-touch` work.

meson patch for nixpkgs_cmake_prefix_path
```diff
diff --git a/mesonbuild/dependencies/data/CMakePathInfo.txt b/mesonbuild/dependencies/data/CMakePathInfo.txt
index 662ec58..4d5f4e4 100644
--- a/mesonbuild/dependencies/data/CMakePathInfo.txt
+++ b/mesonbuild/dependencies/data/CMakePathInfo.txt
@@ -5,6 +5,7 @@ list(APPEND TMP_PATHS_LIST ${CMAKE_PREFIX_PATH})
 list(APPEND TMP_PATHS_LIST ${CMAKE_FRAMEWORK_PATH})
 list(APPEND TMP_PATHS_LIST ${CMAKE_APPBUNDLE_PATH})
 list(APPEND TMP_PATHS_LIST $ENV{CMAKE_PREFIX_PATH})
+list(APPEND TMP_PATHS_LIST $ENV{NIXPKGS_CMAKE_PREFIX_PATH})
 list(APPEND TMP_PATHS_LIST $ENV{CMAKE_FRAMEWORK_PATH})
 list(APPEND TMP_PATHS_LIST $ENV{CMAKE_APPBUNDLE_PATH})
 list(APPEND TMP_PATHS_LIST ${CMAKE_SYSTEM_PREFIX_PATH})

```
tho, in the case of `CMAKE_PREFIX_PATH` meson takes from the env, removes duplicates and then passes it to cmake on the command line. so unclear to me what the negative consequences of this patch may be.
