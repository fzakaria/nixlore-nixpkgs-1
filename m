From: "Keith Dietz" <keith.dietz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Formatted default.nix files using nixfmt
Date: Sat, 14 Dec 2024 06:29:07 +0000
Message-ID: <365124.patch.e02e61e99535@nixpkgs.nixlore.dev>
In-Reply-To: <365124@nixpkgs.nixlore.dev>
References: <365124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365124/commits/e02e61e995355e20b1955922363e5fc68dcb52f3
X-GitHub-Login: Echo1429
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/nemodex-usb-flasher/default.nix          | 15 ++++++++++-----
 pkgs/nemodex-usb-flasher/default.nix              | 10 ++++++----
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/nemodex-usb-flasher/default.nix b/pkgs/applications/misc/nemodex-usb-flasher/default.nix
index 10906506cb58..20d3fd0783de 100644
--- a/pkgs/applications/misc/nemodex-usb-flasher/default.nix
+++ b/pkgs/applications/misc/nemodex-usb-flasher/default.nix
@@ -1,7 +1,9 @@
-{ pkgs ? import (builtins.fetchTarball {
-  url = "https://nixos.org/channels/nixos-24.05/nixexprs.tar.xz";
-  sha256 = "06g8b0ga935dnziyzhxznwcx1vb2clc84hcxwrcqb26lgjgwsgbf";
-}) { } }:
+{
+  pkgs ? import (builtins.fetchTarball {
+    url = "https://nixos.org/channels/nixos-24.05/nixexprs.tar.xz";
+    sha256 = "06g8b0ga935dnziyzhxznwcx1vb2clc84hcxwrcqb26lgjgwsgbf";
+  }) { },
+}:
 
 pkgs.stdenv.mkDerivation {
   pname = "nemodex-usb-flasher";
@@ -9,7 +11,10 @@ pkgs.stdenv.mkDerivation {
 
   src = ./.;
 
-  nativeBuildInputs = [ pkgs.python3 pkgs.makeWrapper ];
+  nativeBuildInputs = [
+    pkgs.python3
+    pkgs.makeWrapper
+  ];
 
   buildInputs = [
     pkgs.python3Packages.tkinter
diff --git a/pkgs/nemodex-usb-flasher/default.nix b/pkgs/nemodex-usb-flasher/default.nix
index 2eb1cfb2826d..a240734bb4bc 100644
--- a/pkgs/nemodex-usb-flasher/default.nix
+++ b/pkgs/nemodex-usb-flasher/default.nix
@@ -1,7 +1,9 @@
-{ pkgs ? import (builtins.fetchTarball {
-  url = "https://nixos.org/channels/nixos-24.05/nixexprs.tar.xz";
-  sha256 = "06g8b0ga935dnziyzhxznwcx1vb2clc84hcxwrcqb26lgjgwsgbf";
-}) {} }:
+{
+  pkgs ? import (builtins.fetchTarball {
+    url = "https://nixos.org/channels/nixos-24.05/nixexprs.tar.xz";
+    sha256 = "06g8b0ga935dnziyzhxznwcx1vb2clc84hcxwrcqb26lgjgwsgbf";
+  }) { },
+}:
 
 pkgs.stdenv.mkDerivation {
   pname = "nemodex-usb-flasher";
