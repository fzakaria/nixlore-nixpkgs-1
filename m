From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] qt6.qtshadertools: fix cross
Date: Sat, 04 Nov 2023 21:36:19 +0000
Message-ID: <265528.patch.82baad5e2fcf@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/82baad5e2fcfc99f35cf18565c2033159ceedd5e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtshadertools.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
index 5a4b894b9abd..0337ce1e077b 100644
--- a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
@@ -1,8 +1,10 @@
-{ qtModule
+{ lib
+, stdenv
+, qtModule
 , qtbase
 }:
 
 qtModule {
   pname = "qtshadertools";
-  propagatedBuildInputs = [ qtbase ];
+  buildInputs = [ qtbase ];
 }
