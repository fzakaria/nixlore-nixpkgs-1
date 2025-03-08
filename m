From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: circt: incompatible with cmake `find_package`
Date: Sat, 08 Mar 2025 18:04:43 +0000
Message-ID: <388175.c2708422486@nixpkgs.nixlore.dev>
In-Reply-To: <388175@nixpkgs.nixlore.dev>
References: <388175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388175#issuecomment-2708422486
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YikeZhou I tried patching the cmake files on my personal repository. Can you try this on your environment? I have attached a diff I applied on the provided sample.

diff
```diff
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 2e6271f..e7a0140 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -3,4 +3,7 @@ project(hello VERSION 0.1.0 LANGUAGES C CXX)

 find_package(CIRCT REQUIRED CONFIG)

-add_executable(hello main.cpp)
\ No newline at end of file
+add_executable(hello main.cpp)
+
+include(GNUInstallDirs)
+install(TARGETS hello DESTINATION ${CMAKE_INSTALL_BINDIR})
diff --git a/default.nix b/default.nix
index d34d536..2a0b7b4 100644
--- a/default.nix
+++ b/default.nix
@@ -1,5 +1,8 @@
 {
-  pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.11") { },
+  pkgs ?
+    import
+      (fetchTarball "https://github.com/pineapplehunter/nixpkgs/tarball/80a8ba12feb3b2e6f971e690891c52ec41a93e84")
+      { },
 }:
 {
   hello = pkgs.callPackage ./hello.nix { };
```
