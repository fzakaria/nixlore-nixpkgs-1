From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wyoming-piper: enable tests
Date: Wed, 25 Jun 2025 22:07:21 +0000
Message-ID: <420057.patch.4ab09819c1f2@nixpkgs.nixlore.dev>
In-Reply-To: <420057@nixpkgs.nixlore.dev>
References: <420057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420057/commits/4ab09819c1f2f392ff0fddb88584e209eadafd0c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wy/wyoming-piper/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
index 69cd29d83052..7279c43f9477 100644
--- a/pkgs/by-name/wy/wyoming-piper/package.nix
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -33,7 +33,17 @@ python3Packages.buildPythonApplication rec {
     "wyoming_piper"
   ];
 
-  doCheck = false;
+  nativeCheckInputs = with python3Packages; [
+    numpy
+    pytest-asyncio
+    pytestCheckHook
+    python-speech-features
+  ];
+
+  disabledTests = [
+    # network access
+    "test_piper"
+  ];
 
   meta = with lib; {
     changelog = "https://github.com/rhasspy/wyoming-piper/blob/${src.tag}/CHANGELOG.md";
