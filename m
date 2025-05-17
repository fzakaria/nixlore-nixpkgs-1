From: "Peter Membrey" <peter@membrey.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add dependency 'ar' and fix path
Date: Sat, 17 May 2025 09:28:10 +0000
Message-ID: <407857.patch.0f5c286263ef@nixpkgs.nixlore.dev>
In-Reply-To: <407857@nixpkgs.nixlore.dev>
References: <407857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407857/commits/0f5c286263efb6cccf73e1ecffee960db5aaa69c
X-GitHub-Login: pmembrey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debsigs/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/de/debsigs/package.nix b/pkgs/by-name/de/debsigs/package.nix
index ce9cba98f6d0..ec3bc52be75d 100644
--- a/pkgs/by-name/de/debsigs/package.nix
+++ b/pkgs/by-name/de/debsigs/package.nix
@@ -1,4 +1,5 @@
 {
+  binutils,
   lib,
   perlPackages,
   fetchFromGitLab,
@@ -17,6 +18,11 @@ perlPackages.buildPerlPackage rec {
 
   sourceRoot = "${src.name}/perl";
 
+  postPatch = ''
+    substituteInPlace arf.pm \
+      --replace-fail /usr/bin/ar ${binutils.bintools}/bin/ar
+  '';
+
   meta = {
     description = "Manipulate the cryptographic signatures stored inside a .deb file";
     mainProgram = "debsigs";
