From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hamrs: add darwin support
Date: Sun, 16 Mar 2025 21:39:08 +0000
Message-ID: <390502.patch.ce11e7f71936@nixpkgs.nixlore.dev>
In-Reply-To: <390502@nixpkgs.nixlore.dev>
References: <390502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390502/commits/ce11e7f71936549d31c54bd54ee57de04786483e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ha/hamrs/darwin.nix  | 41 +++++++++++++++++++++++++++++++
 pkgs/by-name/ha/hamrs/package.nix |  7 +++++-
 2 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ha/hamrs/darwin.nix

diff --git a/pkgs/by-name/ha/hamrs/darwin.nix b/pkgs/by-name/ha/hamrs/darwin.nix
new file mode 100644
index 000000000000..fd8f413ba6d8
--- /dev/null
+++ b/pkgs/by-name/ha/hamrs/darwin.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  pname,
+  version,
+  meta,
+  fetchurl,
+  _7zz,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src =
+    if stdenvNoCC.hostPlatform.isAarch64 then
+      (fetchurl {
+        url = "https://hamrs-releases.s3.us-east-2.amazonaws.com/${finalAttrs.version}/HAMRS-${finalAttrs.version}.dmg";
+        hash = "sha256-IQ7r2OLwJW4auiNDddzZ99jXxrtPw3uYoGIUEHU1gtc=";
+      })
+    else
+      (fetchurl {
+        url = "https://hamrs-releases.s3.us-east-2.amazonaws.com/${finalAttrs.version}/HAMRS-${finalAttrs.version}-intel.dmg";
+        hash = "sha256-bgWeIARE3gO5FA9MqidfXo1Wdn5wDUa/RNzZBxSKloM=";
+      });
+
+  nativeBuildInputs = if stdenvNoCC.hostPlatform.isAarch64 then [ _7zz ] else [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  inherit meta;
+})
diff --git a/pkgs/by-name/ha/hamrs/package.nix b/pkgs/by-name/ha/hamrs/package.nix
index 28d446b2db76..8a8bbf4c830b 100644
--- a/pkgs/by-name/ha/hamrs/package.nix
+++ b/pkgs/by-name/ha/hamrs/package.nix
@@ -20,9 +20,14 @@ let
       "aarch64-linux"
       "x86_64-linux"
       "i686-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
     ];
     mainProgram = "hamrs";
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 in
-callPackage ./linux.nix { inherit pname version meta; }
+if stdenvNoCC.hostPlatform.isDarwin then
+  callPackage ./darwin.nix { inherit pname version meta; }
+else
+  callPackage ./linux.nix { inherit pname version meta; }
