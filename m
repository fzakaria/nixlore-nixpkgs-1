From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] time-decode: 7.0.2 -> 9.0.0
Date: Sun, 23 Mar 2025 10:16:13 +0000
Message-ID: <392326.patch.45b732a5a4b4@nixpkgs.nixlore.dev>
In-Reply-To: <392326@nixpkgs.nixlore.dev>
References: <392326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392326/commits/45b732a5a4b4afbb2a01abd8ab8037cc7bea72d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/digitalsleuth/time_decode/compare/refs/tags/v7.0.2...v9.0.0

Changelog: https://github.com/digitalsleuth/time_decode/releases/tag/v9.0.0
---
 pkgs/by-name/ti/time-decode/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ti/time-decode/package.nix b/pkgs/by-name/ti/time-decode/package.nix
index eeaa7ba5bebb..f7582b35cf51 100644
--- a/pkgs/by-name/ti/time-decode/package.nix
+++ b/pkgs/by-name/ti/time-decode/package.nix
@@ -6,38 +6,37 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "time-decode";
-  version = "7.0.2";
+  version = "9.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "digitalsleuth";
     repo = "time_decode";
     tag = "v${version}";
-    hash = "sha256-K60xIQ6TWPYlsR6YjIquey5Ioaw4oAId59CPlQNK4yk=";
+    hash = "sha256-kydH5WN2PELq6YnoSBFRsyVnxL+0r09WxXuqFANXuNs=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
+  nativeBuildInputs = with python3.pkgs; [ setuptools ];
 
   propagatedBuildInputs = with python3.pkgs; [
     colorama
-    python-dateutil
+    juliandate
     pyqt6
+    python-dateutil
+    pytz
+    tzdata
   ];
 
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "time_decode"
-  ];
+  pythonImportsCheck = [ "time_decode" ];
 
   meta = with lib; {
     description = "Timestamp and date decoder";
     homepage = "https://github.com/digitalsleuth/time_decode";
     changelog = "https://github.com/digitalsleuth/time_decode/releases/tag/v${version}";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "time-decode";
   };
