From: "wrocket" <152736998+wrocketdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fix path of the package
Date: Sat, 10 Aug 2024 23:10:41 +0000
Message-ID: <333794.patch.da2e0256ec4a@nixpkgs.nixlore.dev>
In-Reply-To: <333794@nixpkgs.nixlore.dev>
References: <333794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333794/commits/da2e0256ec4a4ffe991aadeb4dbdaaea06664dbc
X-GitHub-Login: wrocketdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pe/pedro-raccoon-plymouth/package.nix     | 47 +++++++++++++++++++
 .../themes/pedro-raccoon-plymouth/default.nix | 47 -------------------
 2 files changed, 47 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/pe/pedro-raccoon-plymouth/package.nix
 delete mode 100644 pkgs/data/themes/pedro-raccoon-plymouth/default.nix

diff --git a/pkgs/by-name/pe/pedro-raccoon-plymouth/package.nix b/pkgs/by-name/pe/pedro-raccoon-plymouth/package.nix
new file mode 100644
index 000000000000..908100b14b88
--- /dev/null
+++ b/pkgs/by-name/pe/pedro-raccoon-plymouth/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  lib,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "pedro-raccoon-plymouth";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "FilaCo";
+    repo = "pedro-raccoon-plymouth";
+    rev = "01ff1f44d5cac1a2fe961a67b70dd6af1cf7fa8a";
+    hash = "sha256-L+jfH2edHN6kqqjpAesRr317ih3r4peGklRwvziksHE=";
+  };
+
+  postPatch = ''
+    # Remove not needed files
+    rm README.md LICENSE
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/plymouth/themes/pedro-raccoon
+    cp pedro-raccoon/* $out/share/plymouth/themes/pedro-raccoon
+    substituteInPlace $out/share/plymouth/themes/pedro-raccoon/pedro-raccoon.plymouth \
+      --replace-fail "/usr/" "$out/"
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Simple Pedro racoon meme Plymouth theme.";
+    longDescription = ''
+      Simple Pedro racoon meme Plymouth theme.
+    '';
+    homepage = "https://github.com/FilaCo/pedro-raccoon-plymouth";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ wrocket ];
+  };
+}
diff --git a/pkgs/data/themes/pedro-raccoon-plymouth/default.nix b/pkgs/data/themes/pedro-raccoon-plymouth/default.nix
deleted file mode 100644
index 908100b14b88..000000000000
--- a/pkgs/data/themes/pedro-raccoon-plymouth/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  stdenvNoCC,
-  fetchFromGitHub,
-  lib,
-  unstableGitUpdater,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "pedro-raccoon-plymouth";
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "FilaCo";
-    repo = "pedro-raccoon-plymouth";
-    rev = "01ff1f44d5cac1a2fe961a67b70dd6af1cf7fa8a";
-    hash = "sha256-L+jfH2edHN6kqqjpAesRr317ih3r4peGklRwvziksHE=";
-  };
-
-  postPatch = ''
-    # Remove not needed files
-    rm README.md LICENSE
-  '';
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/plymouth/themes/pedro-raccoon
-    cp pedro-raccoon/* $out/share/plymouth/themes/pedro-raccoon
-    substituteInPlace $out/share/plymouth/themes/pedro-raccoon/pedro-raccoon.plymouth \
-      --replace-fail "/usr/" "$out/"
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Simple Pedro racoon meme Plymouth theme.";
-    longDescription = ''
-      Simple Pedro racoon meme Plymouth theme.
-    '';
-    homepage = "https://github.com/FilaCo/pedro-raccoon-plymouth";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ wrocket ];
-  };
-}
