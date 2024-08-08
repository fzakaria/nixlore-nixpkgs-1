From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mackup: 0.8.40 -> 0.8.41
Date: Thu, 08 Aug 2024 09:52:11 +0000
Message-ID: <333199.patch.3a55d6d070f2@nixpkgs.nixlore.dev>
In-Reply-To: <333199@nixpkgs.nixlore.dev>
References: <333199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333199/commits/3a55d6d070f293e3a4d08713b6baacf51e4e7412
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mackup/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
index 56b90a35fd7e..63113960f5ec 100644
--- a/pkgs/by-name/ma/mackup/package.nix
+++ b/pkgs/by-name/ma/mackup/package.nix
@@ -3,29 +3,19 @@
   python3Packages,
   fetchFromGitHub,
   procps,
-  fetchpatch2,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "mackup";
-  version = "0.8.40";
+  version = "0.8.41";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lra";
     repo = "mackup";
-    rev = "refs/tags/${version}";
-    hash = "sha256-hAIl9nGFRaROlt764IZg4ejw+b1dpnYpiYq4CB9dJqQ=";
+    rev = "${version}";
+    hash = "sha256-eWSBl8BTg2FLI21DQcnepBFPF08bfm0V8lYB4mMbAiw=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "remove-six.patch";
-      url = "https://github.com/lra/mackup/commit/31ae717d40360e2e9d2d46518f57dcdc95b165ca.patch";
-      hash = "sha256-M2gtY03SOlPefsHREPmeajhnfmIoHbNYjm+W4YZqwKM=";
-      excludes = [ "CHANGELOG.md" ];
-    })
-  ];
-
   postPatch = ''
     substituteInPlace mackup/utils.py \
       --replace-fail '"/usr/bin/pgrep"' '"${lib.getExe' procps "pgrep"}"' \
@@ -41,6 +31,9 @@ python3Packages.buildPythonApplication rec {
 
   pytestFlagsArray = [ "tests/*.py" ];
 
+  # Disabling tests failing on darwin due to a missing pgrep binary on procps
+  disabledTests = [ "test_is_process_running" ];
+
   meta = {
     description = "A tool to keep your application settings in sync (OS X/Linux)";
     changelog = "https://github.com/lra/mackup/releases/tag/${version}";
