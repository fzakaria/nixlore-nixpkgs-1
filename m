From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mactracker: init at 7.13
Date: Mon, 09 Dec 2024 15:38:52 +0000
Message-ID: <363615.patch.6b41e525a1ee@nixpkgs.nixlore.dev>
In-Reply-To: <363615@nixpkgs.nixlore.dev>
References: <363615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363615/commits/6b41e525a1ee6d9f3b32bd9ddd39d138a9202623
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mactracker/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ma/mactracker/package.nix

diff --git a/pkgs/by-name/ma/mactracker/package.nix b/pkgs/by-name/ma/mactracker/package.nix
new file mode 100644
index 000000000000..faf8d004e70a
--- /dev/null
+++ b/pkgs/by-name/ma/mactracker/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mactracker";
+  version = "7.13";
+
+  src = fetchurl {
+    url = "https://mactracker.ca/downloads/Mactracker_${finalAttrs.version}.zip";
+    hash = "sha256-GbaGhYF9Pf3EpzoLQd9fkWYxHFwCkYdlRyy33lieUxM=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+  dontUnpack = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = "Mactracker.app";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    unzip -d $out/Applications $src -x '__MACOSX/*'
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Mactracker provides detailed information on every Apple Macintosh, iPod, iPhone, iPad, and Apple Watch ever made";
+    homepage = "https://mactracker.ca";
+    changelog = "https://mactracker.ca/releasenotes-mac.html";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+  };
+})
