From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] waydroid: modernise
Date: Thu, 05 Sep 2024 19:47:00 +0000
Message-ID: <339882.patch.2321fc4268c5@nixpkgs.nixlore.dev>
In-Reply-To: <339882@nixpkgs.nixlore.dev>
References: <339882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339882/commits/2321fc4268c5aaa52bcaff74c6ebad2cb6581c0a
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wa/waydroid/package.nix b/pkgs/by-name/wa/waydroid/package.nix
index ad6ed0daa85e..2de20c481850 100644
--- a/pkgs/by-name/wa/waydroid/package.nix
+++ b/pkgs/by-name/wa/waydroid/package.nix
@@ -24,10 +24,10 @@ python3Packages.buildPythonApplication rec {
   format = "other";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-/dFvhiK3nCOOmAtrYkQEB8Ge8Rf1ea5cDO7puTwS5bI=";
+    owner = "waydroid";
+    repo = "waydroid";
+    rev = "refs/tags/${version}";
+    hash = "sha256-/dFvhiK3nCOOmAtrYkQEB8Ge8Rf1ea5cDO7puTwS5bI=";
   };
 
   patches = [
@@ -60,9 +60,10 @@ python3Packages.buildPythonApplication rec {
   dontWrapPythonPrograms = true;
   dontWrapGApps = true;
 
-  installPhase = ''
-    make install PREFIX=$out USE_SYSTEMD=0
-  '';
+  installFlags = [
+    "PREFIX=$(out)"
+    "USE_SYSTEMD=0"
+  ];
 
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
@@ -99,10 +100,10 @@ python3Packages.buildPythonApplication rec {
   '';
 
   meta = {
-    description = "Waydroid is a container-based approach to boot a full Android system on a regular GNU/Linux system like Ubuntu";
+    description = "Container-based approach to boot a full Android system on a regular GNU/Linux system";
     mainProgram = "waydroid";
     homepage = "https://github.com/waydroid/waydroid";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ mcaju ];
   };
