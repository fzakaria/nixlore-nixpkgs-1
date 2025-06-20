From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.slack-sdk: fix test
Date: Fri, 20 Jun 2025 23:52:23 +0000
Message-ID: <418578.patch.3f0aff97b1b8@nixpkgs.nixlore.dev>
In-Reply-To: <418578@nixpkgs.nixlore.dev>
References: <418578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418578/commits/3f0aff97b1b8d23fbc91797da8a10f2a18fffb1a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slack-sdk/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index f8855e4c760a..7e5cb4ba0935 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -6,6 +6,7 @@
   boto3,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   flake8,
   moto,
   psutil,
@@ -30,6 +31,14 @@ buildPythonPackage rec {
     hash = "sha256-yjYpALyHSTLQSuwd6xth7nqfi3m1C9tqnWrrVRmI220=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-aiohttp-test_init_with_loop.patch";
+      url = "https://github.com/slackapi/python-slack-sdk/pull/1697.patch";
+      hash = "sha256-rHaJBH/Yxm3Sz/jmzc4G1pVJJXz0PL2880bz5n7w3ck=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
