From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jefferson: 0.4.5 -> 0.4.6
Date: Tue, 11 Feb 2025 16:10:04 +0000
Message-ID: <381213.patch.e6da6a19bda2@nixpkgs.nixlore.dev>
In-Reply-To: <381213@nixpkgs.nixlore.dev>
References: <381213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381213/commits/e6da6a19bda25d9594a833c8d7d40e795993d63d
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cstruct` workaround is no longer needed.
---
 pkgs/by-name/je/jefferson/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/je/jefferson/package.nix b/pkgs/by-name/je/jefferson/package.nix
index 8db93d43cdb3..d1b95dd2df0a 100644
--- a/pkgs/by-name/je/jefferson/package.nix
+++ b/pkgs/by-name/je/jefferson/package.nix
@@ -7,14 +7,15 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "jefferson";
-  version = "0.4.5";
+  version = "0.4.6";
   format = "pyproject";
+  disabled = python3.pkgs.pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "onekey-sec";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-PGtrvZ0cQvdiswn2Bk43c3LbIZqJyvNe5rnTPw/ipUM=";
+    hash = "sha256-6eh4i9N3aArU8+W8K341pp9J0QYEojDiMrEc8yax4SY=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
@@ -27,8 +28,6 @@ python3.pkgs.buildPythonApplication rec {
     lzallright
   ];
 
-  pythonRelaxDeps = [ "cstruct" ];
-
   pythonImportsCheck = [
     "jefferson"
   ];
