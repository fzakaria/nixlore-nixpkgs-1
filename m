From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgbm: 24.3.2 -> 24.3.3
Date: Fri, 03 Jan 2025 19:19:42 +0000
Message-ID: <370701.patch.cce7fa4032f1@nixpkgs.nixlore.dev>
In-Reply-To: <370701@nixpkgs.nixlore.dev>
References: <370701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370701/commits/cce7fa4032f1c97a491025c170c105d9133451ec
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/gbm.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/mesa/gbm.nix b/pkgs/development/libraries/mesa/gbm.nix
index 7b4021b37201..61a502adffda 100644
--- a/pkgs/development/libraries/mesa/gbm.nix
+++ b/pkgs/development/libraries/mesa/gbm.nix
@@ -15,19 +15,9 @@
 let
   common = import ./common.nix { inherit lib fetchFromGitLab; };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mesa-libgbm";
-  inherit (common) meta;
-
-  version = "24.3.2";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "mesa";
-    repo = "mesa";
-    rev = "mesa-${version}";
-    hash = "sha256-6EcSOE73wEz+aS4C+GUVfcbJtGB0MvIL4a6zA1ohVGA=";
-  };
+  inherit (common) version src meta;
 
   mesonAutoFeatures = "disabled";
 
