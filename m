From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hammerspoon: init at 0.9.100
Date: Thu, 29 Feb 2024 09:17:01 +0000
Message-ID: <292296.patch.ab8d9fb55691@nixpkgs.nixlore.dev>
In-Reply-To: <292296@nixpkgs.nixlore.dev>
References: <292296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292296/commits/ab8d9fb55691fdf7d9f73ded88564afbd6f5813e
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/hammerspoon/default.nix            | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/hammerspoon/default.nix

diff --git a/pkgs/os-specific/darwin/hammerspoon/default.nix b/pkgs/os-specific/darwin/hammerspoon/default.nix
new file mode 100644
index 000000000000..2a8dbc9fc174
--- /dev/null
+++ b/pkgs/os-specific/darwin/hammerspoon/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, unzip
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hammerspoon";
+  version = "0.9.100";
+
+  src = fetchurl {
+    name = "Hammerspoon-${finalAttrs.version}.zip";
+    url = "https://github.com/Hammerspoon/hammerspoon/releases/download/${finalAttrs.version}/Hammerspoon-${finalAttrs.version}.zip";
+    hash = "sha256-bc/IB8fOxpLK87GMNsweo69rn0Jpm03yd3NECOTgc5k=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = "Hammerspoon.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/${finalAttrs.sourceRoot}"
+    cp -R . "$out/Applications/${finalAttrs.sourceRoot}"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Tool for powerful automation of macOS";
+    longDescription = ''
+      Hammerspoon is just a bridge between the operating system and a Lua scripting engine.
+      What gives Hammerspoon its power is a set of extensions that expose specific pieces of system functionality, to the user.
+    '';
+    homepage = "http://www.hammerspoon.org";
+    changelog = "http://www.hammerspoon.org/releasenotes/${finalAttrs.version}.html";
+    license = with licenses; [ mit ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ afh ];
+    platforms = [ "aarch64-darwin" "x86_64-darwin" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3eb23f160f6d..7ac6a2abb75a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19732,6 +19732,8 @@ with pkgs;
 
   hammer = callPackage ../development/tools/parsing/hammer { };
 
+  hammerspoon = callPackage ../os-specific/darwin/hammerspoon { };
+
   rcodesign = darwin.apple_sdk_11_0.callPackage ../development/tools/rcodesign {};
 
   rdocker = callPackage ../development/tools/rdocker { };
