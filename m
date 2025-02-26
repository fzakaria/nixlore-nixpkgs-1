From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.posix-socket: disable for OCaml < 4.12
Date: Wed, 26 Feb 2025 20:57:46 +0000
Message-ID: <385383.patch.29cee7df19e1@nixpkgs.nixlore.dev>
In-Reply-To: <385383@nixpkgs.nixlore.dev>
References: <385383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385383/commits/29cee7df19e1172552dc3448d6dc36503cf0295d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/posix/base.nix   | 3 +--
 pkgs/development/ocaml-modules/posix/socket.nix | 2 +-
 pkgs/development/ocaml-modules/posix/time2.nix  | 2 --
 pkgs/development/ocaml-modules/posix/types.nix  | 3 ---
 4 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/posix/base.nix b/pkgs/development/ocaml-modules/posix/base.nix
index 7bdf8f0dd5a9..6d0cd879d4e2 100644
--- a/pkgs/development/ocaml-modules/posix/base.nix
+++ b/pkgs/development/ocaml-modules/posix/base.nix
@@ -13,11 +13,10 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-posix";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-JKJIiuo4lW8DmcK1mJlT22784J1NS2ig860jDbRIjIo=";
   };
 
-  duneVersion = "3";
   minimalOCamlVersion = "4.08";
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/posix/socket.nix b/pkgs/development/ocaml-modules/posix/socket.nix
index 4c3c6cc0f02b..47d422b09322 100644
--- a/pkgs/development/ocaml-modules/posix/socket.nix
+++ b/pkgs/development/ocaml-modules/posix/socket.nix
@@ -5,7 +5,7 @@ buildDunePackage {
 
   inherit (posix-base) version src;
 
-  duneVersion = "3";
+  minimalOCamlVersion = "4.12";
 
   propagatedBuildInputs = [ posix-base ];
 
diff --git a/pkgs/development/ocaml-modules/posix/time2.nix b/pkgs/development/ocaml-modules/posix/time2.nix
index a2fc562496b1..158c30e535d8 100644
--- a/pkgs/development/ocaml-modules/posix/time2.nix
+++ b/pkgs/development/ocaml-modules/posix/time2.nix
@@ -11,8 +11,6 @@ buildDunePackage {
 
   inherit (posix-base) version src;
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [
     posix-base
     posix-types
diff --git a/pkgs/development/ocaml-modules/posix/types.nix b/pkgs/development/ocaml-modules/posix/types.nix
index 8672a7dc29f8..db8529464411 100644
--- a/pkgs/development/ocaml-modules/posix/types.nix
+++ b/pkgs/development/ocaml-modules/posix/types.nix
@@ -5,9 +5,6 @@ buildDunePackage {
 
   inherit (posix-base) version src;
 
-  minimalOCamlVersion = "4.03";
-  duneVersion = "3";
-
   propagatedBuildInputs = [ posix-base ];
 
   meta = posix-base.meta // {
