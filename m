From: "Lysander Mealy" <lysander.mealy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] craft-docs: init at 2.8.8
Date: Mon, 25 Nov 2024 20:18:30 +0000
Message-ID: <359102.patch.0817d73bb762@nixpkgs.nixlore.dev>
In-Reply-To: <359102@nixpkgs.nixlore.dev>
References: <359102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359102/commits/0817d73bb76209fed9643508e5348b873800e94d
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/craft-docs/package.nix | 44 ++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/cr/craft-docs/package.nix

diff --git a/pkgs/by-name/cr/craft-docs/package.nix b/pkgs/by-name/cr/craft-docs/package.nix
new file mode 100644
index 000000000000..5f36bd357dbc
--- /dev/null
+++ b/pkgs/by-name/cr/craft-docs/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "craft-docs";
+  version = "2.8.8";
+
+  src = fetchurl {
+    name = "Craft.dmg";
+    url = "https://res.craft.do/native/sparkle/Craft.dmg";
+    hash = "sha256-5IlzPLzUZmMFEyL2tNDXjvb86/CW4dscVzbnNipKrek=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "Craft.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/Craft.app
+    cp -R . $out/Applications/Craft.app
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Proprietary note-taking and document-writing software.";
+    homepage = "https://craft.do/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ lylythechosenone ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
