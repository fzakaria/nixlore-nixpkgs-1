From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cemu: pin Boost 1.86
Date: Mon, 20 Jan 2025 15:45:26 +0000
Message-ID: <375332.patch.a73a8411978c@nixpkgs.nixlore.dev>
In-Reply-To: <375332@nixpkgs.nixlore.dev>
References: <375332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375332/commits/a73a8411978c6622308d54f1ce3d90a8707c71cc
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cemu/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index a188326d9de4..08d87ce54d8c 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -2,7 +2,8 @@
   lib,
   SDL2,
   addDriverRunpath,
-  boost,
+  # pin Boost 1.86 due to use of boost::asio::io_service
+  boost186,
   cmake,
   cubeb,
   curl,
@@ -81,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    boost
+    boost186
     cubeb
     curl
     fmt_9
