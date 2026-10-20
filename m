From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remanager: init at 2.0.1
Date: Tue, 20 Oct 2026 15:29:20 +0000
Message-ID: <576447.patch.32c540610569@nixpkgs.nixlore.dev>
In-Reply-To: <576447@nixpkgs.nixlore.dev>
References: <576447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576447/commits/32c540610569323d260708465735354abc398132
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remanager/package.nix | 99 +++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/re/remanager/package.nix

diff --git a/pkgs/by-name/re/remanager/package.nix b/pkgs/by-name/re/remanager/package.nix
new file mode 100644
index 000000000000..c8f11c6ae481
--- /dev/null
+++ b/pkgs/by-name/re/remanager/package.nix
@@ -0,0 +1,99 @@
+{
+  buildGo126Module,
+  copyDesktopItems,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  lib,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  wails3,
+  webkitgtk_6_0,
+  gtk4,
+}:
+buildGo126Module (
+  finalAttrs:
+  let
+    wails3src = "${
+      fetchFromGitHub {
+        owner = "wailsapp";
+        repo = "wails";
+        tag = "v3.0.0";
+        hash = "sha256-7t4mFX9laPX2pvoom7qSCm/TxxPIWey2u0f3kDjqQFU=";
+      }
+    }/v3";
+  in
+  {
+    __structuredAttrs = true;
+    pname = "remanager";
+    version = "2.0.1";
+    src = fetchFromGitHub {
+      owner = "rmitchellscott";
+      repo = "reManager";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-shaqIwIrH3iqnb5JdjVo3pgVY7DFnfLgxWjS9kM/nhc=";
+    };
+
+    vendorHash = "sha256-W4O1opxLcOL8o1D1mLwiUVcXAuxbN0Gbp9KUpBeCQ00=";
+
+    nativeBuildInputs = [
+      copyDesktopItems
+      nodejs
+      npmHooks.npmConfigHook
+      pkg-config
+      wails3
+    ];
+
+    buildInputs = [
+      webkitgtk_6_0
+      gtk4
+    ];
+
+    # Just build the main package
+    subPackages = [ "./." ];
+
+    # remanager wants to patch their own copy of wails-v3 source
+    postPatch = ''
+      mkdir -p third_party
+      ln -s ${wails3src} third_party/wails-v3
+    '';
+
+    env = {
+      npmDeps = fetchNpmDeps {
+        src = "${finalAttrs.src}/frontend";
+        hash = "sha256-535c/2f6OtiZtlsQKlQfFMSivmMlSd3LRRXRbj9pPFg=";
+      };
+      npmRoot = "frontend";
+    };
+
+    preBuild = ''
+      cd frontend
+      npm install
+      npm run build
+      cd ..
+    '';
+
+    tags = [ "production" ];
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.version=${finalAttrs.version}"
+    ];
+
+    desktopItems = [ "${finalAttrs.src}/flatpak/io.scottlabs.reManager.desktop" ];
+
+    postInstall = ''
+      mkdir -p $out/share/icons/hicolor/scalable/apps
+      cp assets/icon.svg $out/share/icons/hicolor/scalable/apps/io.scottlabs.reManager.svg
+    '';
+
+    meta = {
+      mainProgram = "reManager";
+      description = "Desktop app for managing mods on reMarkable tablets";
+      homepage = "https://github.com/rmitchellscott/reManager";
+      license = lib.licenses.gpl3;
+      maintainers = with lib.maintainers; [ Mop-u ];
+    };
+  }
+)
