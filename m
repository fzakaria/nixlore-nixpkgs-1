From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.oslo-log: fix test failure
Date: Fri, 23 May 2025 09:17:41 +0000
Message-ID: <410090.patch.931899f5a62b@nixpkgs.nixlore.dev>
In-Reply-To: <410090@nixpkgs.nixlore.dev>
References: <410090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410090/commits/931899f5a62b9d3c69de71f7a323722ed9ae2cb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-log/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/oslo-log/default.nix b/pkgs/development/python-modules/oslo-log/default.nix
index 7e34fb1f7cc3..936af70c2e87 100644
--- a/pkgs/development/python-modules/oslo-log/default.nix
+++ b/pkgs/development/python-modules/oslo-log/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -35,6 +36,14 @@ buildPythonPackage rec {
     hash = "sha256-ybWrNwP9L7iOzft10TgRFxA4mCRDVozVC2ZAopgITqo=";
   };
 
+  patches = [
+    # remove removed alias from tests
+    (fetchpatch {
+      url = "https://github.com/openstack/oslo.log/commit/69a285a8c830712b4b8aafc8ecd4e2d7654e1ffe.patch";
+      hash = "sha256-e0kRSHJPHITP/XgPHhY5kGzCupE00oBnCJYiUCs3Yks=";
+    })
+  ];
+
   # Manually set version because prb wants to get it from the git upstream repository (and we are
   # installing from tarball instead)
   PBR_VERSION = version;
