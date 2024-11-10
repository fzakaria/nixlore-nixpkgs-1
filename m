From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] awsume: 4.5.3 -> 4.5.5
Date: Sun, 10 Nov 2024 14:02:04 +0000
Message-ID: <354996.patch.aec8232f01b4@nixpkgs.nixlore.dev>
In-Reply-To: <354996@nixpkgs.nixlore.dev>
References: <354996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354996/commits/aec8232f01b4a51f45f99d0ec80c3a33b8555968
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awsume/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/awsume/default.nix b/pkgs/tools/admin/awsume/default.nix
index ff83b6b6cf28..42de084b7cdb 100644
--- a/pkgs/tools/admin/awsume/default.nix
+++ b/pkgs/tools/admin/awsume/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonApplication rec {
   pname = "awsume";
-  version = "4.5.3";
+  version = "4.5.5";
 
   src = fetchFromGitHub {
     owner = "trek10inc";
     repo = "awsume";
     rev = version;
-    sha256 = "sha256-An7omHk2Yxjc6db6Y8QSrtgUvSF5rlVhgxMTpNOePHo=";
+    sha256 = "sha256-lm9YANYckyHDoNbB1wytBm55iyBmUuxFPmZupfpReqc=";
   };
 
   AWSUME_SKIP_ALIAS_SETUP = 1;
@@ -35,7 +35,7 @@ buildPythonApplication rec {
 
   postPatch = ''
     patchShebangs shell_scripts
-    substituteInPlace shell_scripts/{awsume,awsume.fish} --replace "awsumepy" "$out/bin/awsumepy"
+    substituteInPlace shell_scripts/{awsume,awsume.fish} --replace-fail "awsumepy" "$out/bin/awsumepy"
   '';
 
   postInstall = ''
