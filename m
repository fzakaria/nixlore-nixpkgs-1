From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smb3-foundry: clean up installPhase, move to pkgs/by-name
Date: Wed, 07 Feb 2024 19:50:03 +0000
Message-ID: <287056.patch.3cbc0a7859f9@nixpkgs.nixlore.dev>
In-Reply-To: <287056@nixpkgs.nixlore.dev>
References: <287056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287056/commits/3cbc0a7859f9362bd014a8020600bcf7f8c1bd2a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/smb3-foundry/default.nix             | 51 -------------------
 pkgs/by-name/sm/smb3-foundry/package.nix      | 48 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 48 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/misc/smb3-foundry/default.nix
 create mode 100644 pkgs/by-name/sm/smb3-foundry/package.nix

diff --git a/pkgs/applications/misc/smb3-foundry/default.nix b/pkgs/applications/misc/smb3-foundry/default.nix
deleted file mode 100644
index c1a896d88e4f..000000000000
--- a/pkgs/applications/misc/smb3-foundry/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, python3
-, makeWrapper
-}:
-
-let
-  pythonEnv = (python3.withPackages (ps: with ps; [
-    pyside6
-    py65
-    qdarkstyle
-  ]));
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "smb3-foundry";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "mchlnix";
-    repo = "SMB3-Foundry";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-8cf7VhvC372Cqi94n2FSHcoCGblpZoZvBXcXq5jU6CY=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/app
-    cp -R smb3parse foundry scribe data doc VERSION smb3-foundry.py smb3-scribe.py $out/app
-
-    makeWrapper ${pythonEnv}/bin/python $out/bin/smb3-foundry \
-          --add-flags "$out/app/smb3-foundry.py"
-    makeWrapper ${pythonEnv}/bin/python $out/bin/smb3-scribe \
-          --add-flags "$out/app/smb3-scribe.py"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    changelog = "https://github.com/mchlnix/SMB3-Foundry/releases/tag/${finalAttrs.version}";
-    description = "A modern Super Mario Bros. 3 Level Editor";
-    homepage = "https://github.com/mchlnix/SMB3-Foundry";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "smb3-foundry";
-    maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/sm/smb3-foundry/package.nix b/pkgs/by-name/sm/smb3-foundry/package.nix
new file mode 100644
index 000000000000..475bab58ddba
--- /dev/null
+++ b/pkgs/by-name/sm/smb3-foundry/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+}:
+
+let
+  python = (python3.withPackages (ps: with ps; [
+    pyside6
+    py65
+    qdarkstyle
+  ]));
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "smb3-foundry";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "mchlnix";
+    repo = "SMB3-Foundry";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-8cf7VhvC372Cqi94n2FSHcoCGblpZoZvBXcXq5jU6CY=";
+  };
+
+  buildInputs = [ python ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/smb3-foundry $out/bin
+    cp -r smb3parse foundry scribe data doc VERSION smb3-foundry.py smb3-scribe.py $out/share/smb3-foundry
+
+    ln -s $out/share/smb3-foundry/smb3-foundry.py $out/bin/smb3-foundry
+    ln -s $out/share/smb3-foundry/smb3-scribe.py $out/bin/smb3-scribe
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/mchlnix/SMB3-Foundry/releases/tag/${finalAttrs.version}";
+    description = "A modern Super Mario Bros. 3 Level Editor";
+    homepage = "https://github.com/mchlnix/SMB3-Foundry";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "smb3-foundry";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 701ca27a7e13..ca79a30f4f57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2050,10 +2050,6 @@ with pkgs;
 
   sorted-grep = callPackage ../tools/text/sorted-grep { };
 
-  smb3-foundry = callPackage ../applications/misc/smb3-foundry {
-    python3 = python311;
-  };
-
   smbmap = callPackage ../tools/security/smbmap { };
 
   smbscan = callPackage ../tools/security/smbscan { };
