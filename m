From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libseccomp: test python bindings in passthru
Date: Mon, 27 Jan 2025 07:08:09 +0000
Message-ID: <377221.patch.c8dedb8230eb@nixpkgs.nixlore.dev>
In-Reply-To: <377221@nixpkgs.nixlore.dev>
References: <377221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377221/commits/c8dedb8230ebc24b1aab685b8f687edc89426efa
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libseccomp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libseccomp/package.nix b/pkgs/by-name/li/libseccomp/package.nix
index 2d238f64dc66..a06233a88a64 100644
--- a/pkgs/by-name/li/libseccomp/package.nix
+++ b/pkgs/by-name/li/libseccomp/package.nix
@@ -7,6 +7,7 @@
   which,
   gperf,
   nix-update-script,
+  python3Packages,
 }:
 
 stdenv.mkDerivation rec {
@@ -51,6 +52,9 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = {
+      inherit (python3Packages) seccomp;
+    };
   };
 
   meta = with lib; {
