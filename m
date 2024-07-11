From: "Nebula" <me@itsnebula.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] figma: init at 124.1.16
Date: Thu, 11 Jul 2024 22:32:43 +0000
Message-ID: <326393.patch.5ae928ad48ca@nixpkgs.nixlore.dev>
In-Reply-To: <326393@nixpkgs.nixlore.dev>
References: <326393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326393/commits/5ae928ad48ca525ad2d42fcd569029a6bec809e1
X-GitHub-Login: itsnebulalol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  7 ++++
 pkgs/by-name/fi/figma/package.nix | 56 +++++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/fi/figma/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d7bbd2146bf9..dc7663bbc8d7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14151,6 +14151,13 @@
     githubId = 2287221;
     name = "Andreas Zweili";
   };
+  nebula = {
+    name = "Dominic Frye";
+    email = "me@itsnebula.net";
+    matrix = "@nebula:itsnebula.net";
+    github = "itsnebulalol";
+    githubId = 18669106;
+  };
   Necior = {
     email = "adrian@sadlocha.eu";
     github = "Necior";
diff --git a/pkgs/by-name/fi/figma/package.nix b/pkgs/by-name/fi/figma/package.nix
new file mode 100644
index 000000000000..7a16aa99a3e4
--- /dev/null
+++ b/pkgs/by-name/fi/figma/package.nix
@@ -0,0 +1,56 @@
+{ lib
+, unzip
+, fetchurl
+, stdenvNoCC
+}:
+
+let
+  appName = "Figma.app";
+  dist = {
+    aarch64-darwin = {
+      arch = "mac-arm";
+      sha256 = "sha256-HZwZ0CJx7iez0l8BAxY+NVIJhdVt0zYk42PQsuabWHg=";
+    };
+
+    x86_64-darwin = {
+      arch = "mac";
+      sha256 = "sha256-PccA+PJCdyXpB229nZd89P8vsycuUquxezMahe+roFU=";
+    };
+  }.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "figma";
+  version = "124.1.16";
+
+  src = fetchurl {
+    url = "https://desktop.figma.com/${dist.arch}/Figma-${finalAttrs.version}.zip";
+    inherit (dist) sha256;
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  dontFixup = true;
+
+  sourceRoot = appName;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/${appName}
+    cp -r . $out/Applications/${appName}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Collaborative application for interface design";
+    homepage = "https://figma.com/";
+    license = licenses.unfree;
+    platforms = platforms.darwin;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ nebula ];
+  };
+})
+
