From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] polonium: move to by-name
Date: Wed, 07 Aug 2024 18:07:22 +0000
Message-ID: <333050.patch.aec56267ba8f@nixpkgs.nixlore.dev>
In-Reply-To: <333050@nixpkgs.nixlore.dev>
References: <333050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333050/commits/aec56267ba8fec995115ee06b55941f27e718780
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polonium/package.nix          | 55 +++++++++++++++++++
 .../plasma-5/3rdparty/addons/polonium.nix     | 55 -------------------
 pkgs/desktops/plasma-5/default.nix            |  1 -
 3 files changed, 55 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/po/polonium/package.nix
 delete mode 100644 pkgs/desktops/plasma-5/3rdparty/addons/polonium.nix

diff --git a/pkgs/by-name/po/polonium/package.nix b/pkgs/by-name/po/polonium/package.nix
new file mode 100644
index 000000000000..412774af533b
--- /dev/null
+++ b/pkgs/by-name/po/polonium/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, fetchFromGitHub
+, buildNpmPackage
+, libsForQt5
+}:
+
+# how to update:
+# 1. check out the tag for the version in question
+# 2. run `prefetch-npm-deps package-lock.json`
+# 3. update npmDepsHash with the output of the previous step
+
+buildNpmPackage rec {
+  pname = "polonium";
+  version = "1.0rc";
+
+  src = fetchFromGitHub {
+    owner = "zeroxoneafour";
+    repo = pname;
+    rev = "v" + version;
+    hash = "sha256-AdMeIUI7ZdctpG/kblGdk1DBy31nDyolPVcTvLEHnNs=";
+  };
+
+  npmDepsHash = "sha256-kaT3Uyq+/JkmebakG9xQuR4Kjo7vk6BzI1/LffOj/eo=";
+
+  dontConfigure = true;
+
+  # the installer does a bunch of stuff that fails in our sandbox, so just build here and then we
+  # manually do the install
+  buildFlags = [ "res" "src" ];
+
+  nativeBuildInputs = with libsForQt5; [ plasma-framework ];
+
+  dontNpmBuild = true;
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    plasmapkg2 --install pkg --packageroot $out/share/kwin/scripts
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Auto-tiler that uses KWin 6.0+ tiling functionality";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      peterhoeg
+      kotatsuyaki
+      HeitorAugustoLN
+    ];
+    inherit (libsForQt5.plasma-framework.meta) platforms;
+  };
+}
diff --git a/pkgs/desktops/plasma-5/3rdparty/addons/polonium.nix b/pkgs/desktops/plasma-5/3rdparty/addons/polonium.nix
deleted file mode 100644
index 6b924cd92287..000000000000
--- a/pkgs/desktops/plasma-5/3rdparty/addons/polonium.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildNpmPackage
-, plasma-framework
-}:
-
-# how to update:
-# 1. check out the tag for the version in question
-# 2. run `prefetch-npm-deps package-lock.json`
-# 3. update npmDepsHash with the output of the previous step
-
-buildNpmPackage rec {
-  pname = "polonium";
-  version = "1.0rc";
-
-  src = fetchFromGitHub {
-    owner = "zeroxoneafour";
-    repo = pname;
-    rev = "v" + version;
-    hash = "sha256-AdMeIUI7ZdctpG/kblGdk1DBy31nDyolPVcTvLEHnNs=";
-  };
-
-  npmDepsHash = "sha256-kaT3Uyq+/JkmebakG9xQuR4Kjo7vk6BzI1/LffOj/eo=";
-
-  dontConfigure = true;
-
-  # the installer does a bunch of stuff that fails in our sandbox, so just build here and then we
-  # manually do the install
-  buildFlags = [ "res" "src" ];
-
-  nativeBuildInputs = [ plasma-framework ];
-
-  dontNpmBuild = true;
-
-  dontWrapQtApps = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    plasmapkg2 --install pkg --packageroot $out/share/kwin/scripts
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Auto-tiler that uses KWin 6.0+ tiling functionality";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      peterhoeg
-      kotatsuyaki
-      HeitorAugustoLN
-    ];
-    inherit (plasma-framework.meta) platforms;
-  };
-}
diff --git a/pkgs/desktops/plasma-5/default.nix b/pkgs/desktops/plasma-5/default.nix
index 46b9e0c3a65e..b1fa8a7068a1 100644
--- a/pkgs/desktops/plasma-5/default.nix
+++ b/pkgs/desktops/plasma-5/default.nix
@@ -184,7 +184,6 @@ let
         kzones = callPackage ./3rdparty/kwin/scripts/kzones.nix { };
         lightly = callPackage ./3rdparty/lightly { };
         parachute = callPackage ./3rdparty/kwin/scripts/parachute.nix { };
-        polonium = callPackage ./3rdparty/addons/polonium.nix { };
       };
 
     } // lib.optionalAttrs config.allowAliases {
