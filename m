From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] termshot: 0.2.12 -> 0.3.0
Date: Sun, 29 Dec 2024 16:04:35 +0000
Message-ID: <369168.patch.a13e66e36d60@nixpkgs.nixlore.dev>
In-Reply-To: <369168@nixpkgs.nixlore.dev>
References: <369168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369168/commits/a13e66e36d600f11b165f45fac5b2f9b1d88415d
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termshot/go-mod.patch | 12 ------------
 pkgs/by-name/te/termshot/package.nix  |  8 +++-----
 2 files changed, 3 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/by-name/te/termshot/go-mod.patch

diff --git a/pkgs/by-name/te/termshot/go-mod.patch b/pkgs/by-name/te/termshot/go-mod.patch
deleted file mode 100644
index 5618ec24f8b2..000000000000
--- a/pkgs/by-name/te/termshot/go-mod.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/go.mod b/go.mod
-index 6627fb1..a3397a9 100644
---- a/go.mod
-+++ b/go.mod
-@@ -1,6 +1,6 @@
- module github.com/homeport/termshot
- 
--go 1.20
-+go 1.22.0
- 
- require (
- 	github.com/creack/pty v1.1.23
diff --git a/pkgs/by-name/te/termshot/package.nix b/pkgs/by-name/te/termshot/package.nix
index d3e580ae3244..85d39a6f00b8 100644
--- a/pkgs/by-name/te/termshot/package.nix
+++ b/pkgs/by-name/te/termshot/package.nix
@@ -5,18 +5,16 @@
 }:
 buildGoModule rec {
   pname = "termshot";
-  version = "0.2.12";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "homeport";
     repo = "termshot";
     rev = "v${version}";
-    hash = "sha256-ua2tFyOjLeqOpipLoSisASqwjqGEFdkxd2qHybZ1VDU=";
+    hash = "sha256-vvSUdXVLuc3GmxPX9SzSeb8vbmqjhSLjXd9nmU7Q46g=";
   };
 
-  vendorHash = "sha256-JweKjKvShiimFHQwRtoVuongWqqGIPcPz77qEVNec+M=";
-
-  patches = [ ./go-mod.patch ];
+  vendorHash = "sha256-nXAIU07SY/GdWZGASHXDg36cSGKw4elLOBDCoJk/xlU=";
 
   ldflags = [
     "-s"
