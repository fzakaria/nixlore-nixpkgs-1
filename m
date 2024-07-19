From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] i3pystatus: nixfmt-rfc-style
Date: Fri, 19 Jul 2024 21:08:32 +0000
Message-ID: <328526.patch.5b4844a8614f@nixpkgs.nixlore.dev>
In-Reply-To: <328526@nixpkgs.nixlore.dev>
References: <328526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328526/commits/5b4844a8614fb18283f854368b8dbeb1c162d71e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
(cherry picked from commit fce975cf98ab0e4199f0d7afd704889a3b7d21d8)
---
 pkgs/by-name/i3/i3pystatus/package.nix | 54 +++++++++++++++++---------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/i3/i3pystatus/package.nix b/pkgs/by-name/i3/i3pystatus/package.nix
index cc8cb663404d..7dd71ba2353f 100644
--- a/pkgs/by-name/i3/i3pystatus/package.nix
+++ b/pkgs/by-name/i3/i3pystatus/package.nix
@@ -1,12 +1,14 @@
-{ lib
-, fetchFromGitHub
-, libpulseaudio
-, libnotify
-, gobject-introspection
-, python3Packages
-, unstableGitUpdater
-, fetchpatch
-, extraLibs ? [] }:
+{
+  lib,
+  fetchFromGitHub,
+  libpulseaudio,
+  libnotify,
+  gobject-introspection,
+  python3Packages,
+  unstableGitUpdater,
+  fetchpatch,
+  extraLibs ? [ ],
+}:
 
 python3Packages.buildPythonApplication rec {
   # i3pystatus moved to rolling release:
@@ -39,18 +41,29 @@ python3Packages.buildPythonApplication rec {
     libnotify
   ];
 
-  checkInputs = [
-    python3Packages.requests
-  ];
+  checkInputs = [ python3Packages.requests ];
 
-  propagatedBuildInputs = with python3Packages; [
-    keyring colour netifaces psutil basiciw pygobject3
-  ] ++ extraLibs;
+  propagatedBuildInputs =
+    with python3Packages;
+    [
+      keyring
+      colour
+      netifaces
+      psutil
+      basiciw
+      pygobject3
+    ]
+    ++ extraLibs;
 
   makeWrapperArgs = [
     # LC_TIME != C results in locale.Error: unsupported locale setting
-    "--set" "LC_TIME" "C"
-    "--suffix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath [ libpulseaudio ]}"
+    "--set"
+    "LC_TIME"
+    "C"
+    "--suffix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${lib.makeLibraryPath [ libpulseaudio ]}"
   ];
 
   postPatch = ''
@@ -63,7 +76,7 @@ python3Packages.buildPythonApplication rec {
       ''${makeWrapperArgs[@]}
   '';
 
-  passthru.updateScript = unstableGitUpdater {};
+  passthru.updateScript = unstableGitUpdater { };
 
   meta = with lib; {
     mainProgram = "i3pystatus";
@@ -75,6 +88,9 @@ python3Packages.buildPythonApplication rec {
     '';
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = [ maintainers.igsha maintainers.lucasew ];
+    maintainers = [
+      maintainers.igsha
+      maintainers.lucasew
+    ];
   };
 }
