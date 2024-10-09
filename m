From: "Joshua baker" <joshuakb2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvs: use ssh instead of rsh.
Date: Wed, 09 Oct 2024 00:37:09 +0000
Message-ID: <347374.patch.826405d2d7c2@nixpkgs.nixlore.dev>
In-Reply-To: <347374@nixpkgs.nixlore.dev>
References: <347374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347374/commits/826405d2d7c27bc7e4136e29166e940a45eecc4a
X-GitHub-Login: joshuakb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If no ssh executable can be found during the configure phase, CVS
defaults to using rsh for remote connections instead.
---
 pkgs/applications/version-management/cvs/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/cvs/default.nix b/pkgs/applications/version-management/cvs/default.nix
index 7ec801503f76..5c4b6e5835f0 100644
--- a/pkgs/applications/version-management/cvs/default.nix
+++ b/pkgs/applications/version-management/cvs/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, nano }:
+{ lib, stdenv, fetchurl, fetchpatch, nano, runCommand }:
 
 stdenv.mkDerivation rec {
   pname = "cvs";
@@ -9,6 +9,14 @@ stdenv.mkDerivation rec {
     sha256 = "0pjir8cwn0087mxszzbsi1gyfc6373vif96cw4q3m1x6p49kd1bq";
   };
 
+  fake-ssh = runCommand "fakeSsh" {} ''
+    mkdir -p $out/bin
+    touch $out/bin/ssh
+    chmod +x $out/bin/ssh
+  '';
+
+  buildInputs = [fake-ssh];
+
   patches = [
     ./getcwd-chroot.patch
     ./CVE-2012-0804.patch
