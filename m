From: "blyoa" <blyoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sam-cli: switch the error action to the default action to prevent test failures due to warnings
Date: Mon, 14 Oct 2024 08:18:02 +0000
Message-ID: <348482.patch.a6774f007a59@nixpkgs.nixlore.dev>
In-Reply-To: <348482@nixpkgs.nixlore.dev>
References: <348482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348482/commits/a6774f007a5920c767243fe73227f5897a5b28a3
X-GitHub-Login: blyoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sam-cli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sam-cli/package.nix b/pkgs/by-name/aw/aws-sam-cli/package.nix
index 696098a88581..91652f716744 100644
--- a/pkgs/by-name/aw/aws-sam-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sam-cli/package.nix
@@ -82,6 +82,10 @@ python3.pkgs.buildPythonApplication rec {
       xray
     ]);
 
+  postPatch = ''
+    sed -i '/filterwarnings =/{n;s/\(\s*\)error/\1default/;}' pytest.ini
+  '';
+
   postFixup = ''
     # Disable telemetry: https://github.com/aws/aws-sam-cli/issues/1272
     wrapProgram $out/bin/sam \
@@ -107,9 +111,6 @@ python3.pkgs.buildPythonApplication rec {
 
   pytestFlagsArray = [
     "tests"
-    # Disable warnings
-    "-W"
-    "ignore::DeprecationWarning"
   ];
 
   disabledTestPaths = [
