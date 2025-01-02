From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmw: fix build on GCC 14
Date: Thu, 02 Jan 2025 05:19:38 +0000
Message-ID: <370126.patch.156776e5be20@nixpkgs.nixlore.dev>
In-Reply-To: <370126@nixpkgs.nixlore.dev>
References: <370126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370126/commits/156776e5be2034f335f5e7ac9ab9831ce1a91227
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported-by: Sirius902 <10891979+Sirius902@users.noreply.github.com>
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 ...1-function-inclusion-fixes-for-gcc14.patch | 41 +++++++++++++++++++
 pkgs/games/openmw/default.nix                 |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/games/openmw/0001-function-inclusion-fixes-for-gcc14.patch

diff --git a/pkgs/games/openmw/0001-function-inclusion-fixes-for-gcc14.patch b/pkgs/games/openmw/0001-function-inclusion-fixes-for-gcc14.patch
new file mode 100644
index 000000000000..c0b6fb92a783
--- /dev/null
+++ b/pkgs/games/openmw/0001-function-inclusion-fixes-for-gcc14.patch
@@ -0,0 +1,41 @@
+From 59f8403616e8db6dcf8f3489c44b61524044fe64 Mon Sep 17 00:00:00 2001
+From: Fernando Rodrigues <alpha@sigmasquadron.net>
+Date: Thu, 2 Jan 2025 04:28:42 +0000
+Subject: [PATCH] Function inclusion fixes for GCC 14
+
+This patch includes <algorithm> in bsa_file.cpp and <list> in
+charactermanager.hpp to prevent a build failure with GCC 14.
+
+Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
+---
+ apps/openmw/mwstate/charactermanager.hpp | 1 +
+ components/bsa/bsa_file.cpp              | 1 +
+ 2 files changed, 2 insertions(+)
+
+diff --git a/apps/openmw/mwstate/charactermanager.hpp b/apps/openmw/mwstate/charactermanager.hpp
+index 8b3f2b8f8f..fac73b3d44 100644
+--- a/apps/openmw/mwstate/charactermanager.hpp
++++ b/apps/openmw/mwstate/charactermanager.hpp
+@@ -4,6 +4,7 @@
+ #include <boost/filesystem/path.hpp>
+
+ #include "character.hpp"
++#include <list>
+
+ namespace MWState
+ {
+diff --git a/components/bsa/bsa_file.cpp b/components/bsa/bsa_file.cpp
+index 4f795ec0d4..38e97b267b 100644
+--- a/components/bsa/bsa_file.cpp
++++ b/components/bsa/bsa_file.cpp
+@@ -25,6 +25,7 @@
+
+ #include <components/files/constrainedfilestream.hpp>
+
++#include <algorithm>
+ #include <cassert>
+
+ #include <boost/filesystem/path.hpp>
+--
+2.47.0
+
diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
index 91497b50bd19..c83c5648eb62 100644
--- a/pkgs/games/openmw/default.nix
+++ b/pkgs/games/openmw/default.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-zkjVt3GfQZsFXl2Ht3lCuQtDMYQWxhdFO4aGSb3rsyo=";
   };
 
+  patches = [ ./0001-function-inclusion-fixes-for-gcc14.patch ];
+
   postPatch =
     ''
       sed '1i#include <memory>' -i components/myguiplatform/myguidatamanager.cpp # gcc12
