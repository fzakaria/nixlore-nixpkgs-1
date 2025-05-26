From: "bug Q" <source@bug.repair>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmw-tes3mp: add missing stl includes
Date: Mon, 26 May 2025 01:44:19 +0000
Message-ID: <410968.patch.8e84b17306ae@nixpkgs.nixlore.dev>
In-Reply-To: <410968@nixpkgs.nixlore.dev>
References: <410968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410968/commits/8e84b17306ae7de49ad5b76010b847804d8d1856
X-GitHub-Login: bugQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openmw/tes3mp.patch | 39 ++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/pkgs/games/openmw/tes3mp.patch b/pkgs/games/openmw/tes3mp.patch
index c2a78f9db9b0..f0974e0a880a 100644
--- a/pkgs/games/openmw/tes3mp.patch
+++ b/pkgs/games/openmw/tes3mp.patch
@@ -11,3 +11,42 @@ index be365cfb8..204dcdc7b 100644
  #else
      template<typename R, typename... Types>
      constexpr ScriptFunctionPointer(Function<R, Types...> addr) : ScriptIdentity(addr), addr(addr) {}
+diff --git a/apps/openmw/mwstate/charactermanager.hpp b/apps/openmw/mwstate/charactermanager.hpp
+index 2daf73401..ad36d2f06 100644
+--- a/apps/openmw/mwstate/charactermanager.hpp
++++ b/apps/openmw/mwstate/charactermanager.hpp
+@@ -5,6 +5,8 @@
+ 
+ #include "character.hpp"
+ 
++#include <list>
++
+ namespace MWState
+ {
+     class CharacterManager
+diff --git a/components/myguiplatform/myguidatamanager.cpp b/components/myguiplatform/myguidatamanager.cpp
+index 0310e996b..3c4aeffa3 100644
+--- a/components/myguiplatform/myguidatamanager.cpp
++++ b/components/myguiplatform/myguidatamanager.cpp
+@@ -7,6 +7,8 @@
+ 
+ #include <components/debug/debuglog.hpp>
+ 
++#include <memory>
++
+ namespace osgMyGUI
+ {
+ 
+diff --git a/components/vfs/filesystemarchive.cpp b/components/vfs/filesystemarchive.cpp
+index 6eef4b93a..f0d172aa6 100644
+--- a/components/vfs/filesystemarchive.cpp
++++ b/components/vfs/filesystemarchive.cpp
+@@ -4,6 +4,8 @@
+ 
+ #include <components/debug/debuglog.hpp>
+ 
++#include <algorithm>
++
+ namespace VFS
+ {
+ 
