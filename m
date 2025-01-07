From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/16]_{folly,fizz,mvfst,wangle,fbthrift,fb303,edenc?= =?utf-8?q?ommon,watchman}:_2024.12.09.00_->_2025.01.06.00,_add_patches_fo?= =?utf-8?q?r_glog_=E2=89=A5_0.7.0?=
Date: Tue, 07 Jan 2025 16:08:04 +0000
Message-ID: <371610.rc1905689334@nixpkgs.nixlore.dev>
In-Reply-To: <371610.rc1905035904@nixpkgs.nixlore.dev>
References: <371610@nixpkgs.nixlore.dev> <371610.rc1905035904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371610#discussion_r1905689334
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edencommon/glog-0.7.patch b/pkgs/by-name/ed/edencommon/glog-0.7.patch
> @@ -0,0 +1,27 @@
> [...]
> ++++ b/CMakeLists.txt
> +@@ -50,8 +50,7 @@
> +   "${CMAKE_CURRENT_SOURCE_DIR}/build/fbcode_builder/CMake"
> +   ${CMAKE_MODULE_PATH})
> + 
> +-find_package(Glog MODULE REQUIRED)
> +-include_directories(${GLOG_INCLUDE_DIR})
> ++find_package(Glog CONFIG REQUIRED)

They require signing a CLA and there’s an open Folly issue with a link to the AUR patch that they’ve completely ignored for half a year. These libraries are all thrown‐over‐the‐wall source dumps exported from Facebook’s monorepo that are a pain to build externally; their provided build scripts just download fixed versions of all their dependencies into place, so I’m not sure they care. Agreed that it would be nice for them to fix it upstream though and perhaps I’ll find the time to jump through all the hoops, but I just wanted to get thousands of builds unblocked on `staging-next` for now.
