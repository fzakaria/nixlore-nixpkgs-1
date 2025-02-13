From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] quark-engine: 25.1.1 -> 25.2.1, relax dependency on androguard
Date: Thu, 13 Feb 2025 03:33:26 +0000
Message-ID: <381639.patch.cbe0036b35cb@nixpkgs.nixlore.dev>
In-Reply-To: <381639@nixpkgs.nixlore.dev>
References: <381639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381639/commits/cbe0036b35cbeef2fc0819c0799949a2da40136e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/quark-engine/quark-engine/compare/refs/tags/v25.1.1...v25.2.1

Changelog: https://github.com/quark-engine/quark-engine/releases/tag/v25.2.1
---
 pkgs/by-name/qu/quark-engine/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/quark-engine/package.nix b/pkgs/by-name/qu/quark-engine/package.nix
index 4055484a4c11..1230eb4f7ca2 100644
--- a/pkgs/by-name/qu/quark-engine/package.nix
+++ b/pkgs/by-name/qu/quark-engine/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "quark-engine";
-  version = "25.1.1";
+  version = "25.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "quark-engine";
     repo = "quark-engine";
     tag = "v${version}";
-    hash = "sha256-+Qp0u4mayzBh55yXG2RspRRiW2cQtMA2vrqP7Zvnbl4=";
+    hash = "sha256-avQT6m6DjVham+IMkY2Gcjnb1K1L5PuOxvkqAeLNNhQ=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -35,7 +35,10 @@ python3.pkgs.buildPythonApplication rec {
     tqdm
   ];
 
-  pythonRelaxDeps = [ "r2pipe" ];
+  pythonRelaxDeps = [
+    "r2pipe"
+    "androguard"
+  ];
 
   # Project has no tests
   doCheck = false;
