From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marble-shell-theme: 46.2.3 -> 47.0
Date: Wed, 19 Mar 2025 08:49:26 +0000
Message-ID: <391225.patch.bfcb34cd0f2a@nixpkgs.nixlore.dev>
In-Reply-To: <391225@nixpkgs.nixlore.dev>
References: <391225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391225/commits/bfcb34cd0f2aaec1a8a48c1029ce33baca13c91d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ma/marble-shell-theme/package.nix | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ma/marble-shell-theme/package.nix b/pkgs/by-name/ma/marble-shell-theme/package.nix
index b23c2201c639..bc3e8687257d 100644
--- a/pkgs/by-name/ma/marble-shell-theme/package.nix
+++ b/pkgs/by-name/ma/marble-shell-theme/package.nix
@@ -3,37 +3,47 @@
   stdenvNoCC,
   fetchFromGitHub,
   python3,
+  gnome-shell,
+  dconf,
+  writableTmpDirAsHomeHook,
   colors ? [ "all" ], # Default to install all available colors
   additionalInstallationTweaks ? [ ], # Additional installation tweaks
 }:
+
 assert lib.assertMsg (colors != [ ]) "The `colors` list can not be empty";
+
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "marble-shell-theme";
-  version = "46.2.3";
+  version = "47.0";
 
   src = fetchFromGitHub {
     owner = "imarkoff";
     repo = "Marble-shell-theme";
-    rev = "5971b15d8115c60c3a16b1d219ecffd2cfcdb323";
-    hash = "sha256-TX6BSS29EAi2PjL1fMvEKD12RjB9xrfqPSQsJJrUcJg=";
+    tag = finalAttrs.version;
+    hash = "sha256-+uPjwOUwrdFfBvpWtuZhe789v2xvZG3XeFyYw8HP8QM=";
   };
 
-  nativeBuildInputs = [ python3 ];
+  nativeBuildInputs = [
+    python3
+    gnome-shell
+    dconf
+    writableTmpDirAsHomeHook
+  ];
 
-  patchPhase = ''
-    runHook prePatch
+  postPatch = ''
     substituteInPlace scripts/config.py \
       --replace-fail "~/.themes" ".themes"
-    runHook postPatch
   '';
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/share/themes
+
     python install.py ${
       lib.escapeShellArgs (map (color: "--${color}") colors)
     } ${lib.escapeShellArgs additionalInstallationTweaks}
-    cp -r .themes/* $out/share/themes/
+    mkdir -p $out/share
+    cp -r .themes $out/share/themes
+
     runHook postInstall
   '';
 
