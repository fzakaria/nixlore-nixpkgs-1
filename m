From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.aioxmpp: fix tests
Date: Tue, 13 May 2025 19:33:57 +0000
Message-ID: <406835.patch.5028a20d6969@nixpkgs.nixlore.dev>
In-Reply-To: <406835@nixpkgs.nixlore.dev>
References: <406835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406835/commits/5028a20d69693c006452e73bbddc6974ccc09e7b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioxmpp/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/aioxmpp/default.nix b/pkgs/development/python-modules/aioxmpp/default.nix
index ce4c4970dc66..3e063468a8c2 100644
--- a/pkgs/development/python-modules/aioxmpp/default.nix
+++ b/pkgs/development/python-modules/aioxmpp/default.nix
@@ -34,6 +34,13 @@ buildPythonPackage rec {
     hash = "sha256-bQPKEM5eKhFI3Kx3U1espdxqjnG4yUgOXmYCrd98PDo=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/bookmarks/test_service.py \
+      --replace-fail 'can only assign an iterable$' 'must assign iterable'
+    substituteInPlace tests/test_utils.py \
+      --replace-fail 'property of .* has no' 'property .*of .* has no'
+  '';
+
   pythonRelaxDeps = [
     "lxml"
   ];
