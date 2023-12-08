From: "ewuuwe" <oswald.xaver@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Fix Cargo.lock not being used
Date: Fri, 08 Dec 2023 21:34:24 +0000
Message-ID: <272993.patch.5d26d7dce876@nixpkgs.nixlore.dev>
In-Reply-To: <272993@nixpkgs.nixlore.dev>
References: <272993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272993/commits/5d26d7dce876cfedc0d2daeff696deaaf65d3d88
X-GitHub-Login: EwuUwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gnome-resources/Cargo.lock  | 2 +-
 pkgs/tools/system/gnome-resources/default.nix | 5 ++---
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/system/gnome-resources/Cargo.lock b/pkgs/tools/system/gnome-resources/Cargo.lock
index 46b646ab28c8..bae2fc648411 100644
--- a/pkgs/tools/system/gnome-resources/Cargo.lock
+++ b/pkgs/tools/system/gnome-resources/Cargo.lock
@@ -2265,4 +2265,4 @@ dependencies = [
  "proc-macro2",
  "quote",
  "syn 2.0.38",
-]
\ No newline at end of file
+]
diff --git a/pkgs/tools/system/gnome-resources/default.nix b/pkgs/tools/system/gnome-resources/default.nix
index f21af2da47d1..eeff74818de1 100644
--- a/pkgs/tools/system/gnome-resources/default.nix
+++ b/pkgs/tools/system/gnome-resources/default.nix
@@ -29,9 +29,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-OVz1vsmOtH/5sEuyl2BfDqG2/9D1HGtHA0FtPntKQT0=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit src;
-    hash = "sha256-SkCEA9CKqzy0wSIUj0DG6asIysD7G9i3nJ9jwhwAUqY=";
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = ./Cargo.lock;
   };
 
   nativeBuildInputs = [
