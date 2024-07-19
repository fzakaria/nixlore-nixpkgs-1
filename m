From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] i3pystatus: fix tests
Date: Fri, 19 Jul 2024 21:08:31 +0000
Message-ID: <328526.patch.9c8342757b0f@nixpkgs.nixlore.dev>
In-Reply-To: <328526@nixpkgs.nixlore.dev>
References: <328526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328526/commits/9c8342757b0f69bf189589ce5b46f8c95a45268b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
(cherry picked from commit 4613bc2e2af2aef58ea82f40950527367f036d82)
---
 pkgs/by-name/i3/i3pystatus/package.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/i3/i3pystatus/package.nix b/pkgs/by-name/i3/i3pystatus/package.nix
index 375c6509ad26..cc8cb663404d 100644
--- a/pkgs/by-name/i3/i3pystatus/package.nix
+++ b/pkgs/by-name/i3/i3pystatus/package.nix
@@ -5,6 +5,7 @@
 , gobject-introspection
 , python3Packages
 , unstableGitUpdater
+, fetchpatch
 , extraLibs ? [] }:
 
 python3Packages.buildPythonApplication rec {
@@ -20,11 +21,27 @@ python3Packages.buildPythonApplication rec {
     sha256 = "3AGREY+elHQk8kaoFp8AHEzk2jNC/ICGYPh2hXo2G/w=";
   };
 
+  patches = [
+    # absolutifies the path to the test data in buds test so it can be run from anywhere
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/enkore/i3pystatus/pull/869.patch";
+      hash = "sha256-irrD+yQui9GV+tnsDD3Gr9zJNJxWtvMIw+Hm0cUt7og=";
+    })
+  ];
+
   nativeBuildInputs = [
     gobject-introspection
+    python3Packages.pytestCheckHook
+  ];
+
+  buildInputs = [
+    libpulseaudio
+    libnotify
   ];
 
-  buildInputs = [ libpulseaudio libnotify ];
+  checkInputs = [
+    python3Packages.requests
+  ];
 
   propagatedBuildInputs = with python3Packages; [
     keyring colour netifaces psutil basiciw pygobject3
@@ -46,12 +63,10 @@ python3Packages.buildPythonApplication rec {
       ''${makeWrapperArgs[@]}
   '';
 
-  # no tests in tarball
-  doCheck = false;
-
   passthru.updateScript = unstableGitUpdater {};
 
   meta = with lib; {
+    mainProgram = "i3pystatus";
     homepage = "https://github.com/enkore/i3pystatus";
     description = "A complete replacement for i3status";
     longDescription = ''
