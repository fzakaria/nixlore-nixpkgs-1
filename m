From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] enpass-mac: init at 6.11.8.1861
Date: Sun, 05 Jan 2025 12:23:08 +0000
Message-ID: <371111.patch.585e0d8f9808@nixpkgs.nixlore.dev>
In-Reply-To: <371111@nixpkgs.nixlore.dev>
References: <371111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371111/commits/585e0d8f9808993ab37472825d94ab1aa0e2484b
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enpass-mac/package.nix | 57 ++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/en/enpass-mac/package.nix

diff --git a/pkgs/by-name/en/enpass-mac/package.nix b/pkgs/by-name/en/enpass-mac/package.nix
new file mode 100644
index 000000000000..f06f8e790670
--- /dev/null
+++ b/pkgs/by-name/en/enpass-mac/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  gzip,
+  xar,
+  cpio,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "enpass-mac";
+  version = "6.11.8.1861";
+
+  src = fetchurl {
+    url = "https://dl.enpass.io/stable/mac/package/${finalAttrs.version}/Enpass.pkg";
+    hash = "sha256-n0ClsyGTS52ms161CJihIzBI5GjiMIF6HEJ59+jciq8=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [
+    gzip
+    xar
+    cpio
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    xar -xf $src
+    gunzip -dc Enpass_temp.pkg/Payload | cpio -i
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv Enpass.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Choose your own safest place to store passwords";
+    homepage = "https://www.enpass.io";
+    changelog = "https://www.enpass.io/release-notes/macos-website-ver/";
+    license = [ lib.licenses.unfree ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
+    platforms = lib.platforms.darwin;
+  };
+})
