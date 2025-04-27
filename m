From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] variety: fix autostart
Date: Sun, 27 Apr 2025 02:40:23 +0000
Message-ID: <402191.patch.812e5a7393bb@nixpkgs.nixlore.dev>
In-Reply-To: <402191@nixpkgs.nixlore.dev>
References: <402191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402191/commits/812e5a7393bbf05ba71decdd3143d3fd826c7914
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/variety/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
index 565cc55e96c8..6e48e01d7e2d 100644
--- a/pkgs/by-name/va/variety/package.nix
+++ b/pkgs/by-name/va/variety/package.nix
@@ -17,6 +17,7 @@
   imagemagick,
   appindicatorSupport ? true,
   libayatana-appindicator,
+  bash,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -78,6 +79,9 @@ python3Packages.buildPythonApplication rec {
     substituteInPlace variety/VarietyWindow.py \
       --replace-fail '[script,' '["${runtimeShell}", script,' \
       --replace-fail 'check_output(script)' 'check_output(["${runtimeShell}", script])'
+    substituteInPlace data/variety-autostart.desktop.template \
+      --replace-fail "/bin/bash" "${lib.getExe bash}" \
+      --replace-fail "{VARIETY_PATH}" "variety"
   '';
 
   meta = {
