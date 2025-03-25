From: "0x5a4" <1444@wienstroer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yass: init at 2.5.0
Date: Tue, 25 Mar 2025 13:21:00 +0000
Message-ID: <393076.patch.7b7513ed4cc5@nixpkgs.nixlore.dev>
In-Reply-To: <393076@nixpkgs.nixlore.dev>
References: <393076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393076/commits/7b7513ed4cc54b9341acb4f4426e3e2a3ff1828a
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yass/package.nix | 58 ++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ya/yass/package.nix

diff --git a/pkgs/by-name/ya/yass/package.nix b/pkgs/by-name/ya/yass/package.nix
new file mode 100644
index 000000000000..678618e3a778
--- /dev/null
+++ b/pkgs/by-name/ya/yass/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  openjdk8,
+  ant,
+  makeWrapper,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yass";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "SarutaSan72";
+    repo = "Yass";
+    tag = finalAttrs.version;
+    hash = "sha256-eZomMlc8MRqekzRCTOxeN3gaxMmxQK2W61CTlKpUj6g=";
+  };
+
+  nativeBuildInputs = [
+    openjdk8
+    makeWrapper
+  ];
+
+  buildInputs = [ ant ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF8
+    ant -f build-jar.xml compile jar
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/yass
+
+    cp release/yass-${finalAttrs.version}.jar $out/share/yass
+
+    makeWrapper ${lib.getExe openjdk8} $out/bin/yass \
+      --add-flags "-cp $out/share/yass/yass-${finalAttrs.version}.jar yass.YassMain"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Karaoke Editor for finetuning Ultrastar Songs";
+    homepage = "http://yass-along.com/";
+    downloadPage = "https://github.com/SarutaSan72/Yass";
+    changelog = "https://github.com/SarutaSan72/Yass/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ _0x5a4 ];
+    mainProgram = "yass";
+  };
+})
