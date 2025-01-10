From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] satysfiPackages.fonts-dejavu: init at 2.37+satysfi0.0.4
Date: Fri, 10 Jan 2025 04:27:33 +0000
Message-ID: <372555.patch.ba49eca5e239@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555/commits/ba49eca5e239914113c39080a6ce6e8c548f04dc
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../satysfi-packages/fonts-dejavu/default.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/development/satysfi-packages/fonts-dejavu/default.nix

diff --git a/pkgs/development/satysfi-packages/fonts-dejavu/default.nix b/pkgs/development/satysfi-packages/fonts-dejavu/default.nix
new file mode 100644
index 000000000000..3bb9352de9c2
--- /dev/null
+++ b/pkgs/development/satysfi-packages/fonts-dejavu/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  satyrographosInstallHook,
+  dejavu_fonts,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "satysfi-fonts-dejavu";
+  version = "2.37+satysfi0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "zeptometer";
+    repo = "SATySFi-fonts-dejavu";
+    tag = finalAttrs.version;
+    hash = "sha256-y2tigU06C8fs8s+ImxMPUcdQwdj9mGzyRHNdC+TNR+4=";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ satyrographosInstallHook ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/satysfi
+    tmpDir=$(mktemp -d)
+    mkdir -p $tmpDir/dejavu
+    cp -r $src/* $tmpDir
+    cp -rL ${dejavu_fonts}/share/fonts/truetype/* $tmpDir/dejavu
+    satyrographosInstallHook "$tmpDir" "$out/share/satysfi"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "SATySFi font package for DejaVu fonts";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+})
