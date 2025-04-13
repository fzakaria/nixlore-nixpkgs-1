From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inline-snapshot: disable test with hardcoded formatting
Date: Sun, 13 Apr 2025 13:58:20 +0000
Message-ID: <398374.patch.62ba8b1dc64d@nixpkgs.nixlore.dev>
In-Reply-To: <398374@nixpkgs.nixlore.dev>
References: <398374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398374/commits/62ba8b1dc64d75182f4f097664f50a53e3ad7141
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inline-snapshot/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index 03f450d6dd10..44f83ccd464e 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -75,6 +75,11 @@ buildPythonPackage rec {
     "tests/test_formating.py"
   ];
 
+  disabledTests = [
+    # Tests for precise formatting
+    "test_empty_sub_snapshot"
+  ];
+
   meta = with lib; {
     description = "Create and update inline snapshots in Python tests";
     homepage = "https://github.com/15r10nk/inline-snapshot/";
