From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.crc32c: 2.4 -> 2.7.1
Date: Sat, 25 Jan 2025 22:26:12 +0000
Message-ID: <376816.patch.4615c564a256@nixpkgs.nixlore.dev>
In-Reply-To: <376816@nixpkgs.nixlore.dev>
References: <376816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376816/commits/4615c564a256367024cd66d5a2de12bb736d500b
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crc32c/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/crc32c/default.nix b/pkgs/development/python-modules/crc32c/default.nix
index 705a3d0654db..1aa1b5f97f97 100644
--- a/pkgs/development/python-modules/crc32c/default.nix
+++ b/pkgs/development/python-modules/crc32c/default.nix
@@ -8,8 +8,8 @@
 }:
 
 buildPythonPackage rec {
-  version = "2.4";
   pname = "crc32c";
+  version = "2.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
@@ -18,16 +18,17 @@ buildPythonPackage rec {
     owner = "ICRAR";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-rWR2MtTLhqqvgdqEyevg/i8ZHM3OU1bJb27JkBx1J3w=";
+    hash = "sha256-WBFiAbdzV719vPdZkRGei2+Y33RroMZ7FeQmWo/OfE0=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Python software implementation and hardware API of CRC32C checksum algorithm";
     homepage = "https://github.com/ICRAR/crc32c";
+    changelog = "https://github.com/ICRAR/crc32c/blob/master/CHANGELOG.md";
     license = lib.licenses.lgpl21;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
