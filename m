From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pydub: requires audioop-lts
Date: Tue, 04 Feb 2025 19:42:54 +0000
Message-ID: <379400.patch.10145966ed84@nixpkgs.nixlore.dev>
In-Reply-To: <379400@nixpkgs.nixlore.dev>
References: <379400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379400/commits/10145966ed843a91f84ce2ba7700549b7b4e5bc6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydub/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix
index 868173a6c4bd..f2ccc877dde8 100644
--- a/pkgs/development/python-modules/pydub/default.nix
+++ b/pkgs/development/python-modules/pydub/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  audioop-lts,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -40,7 +41,11 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
+
+  dependencies = [
+    audioop-lts
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
