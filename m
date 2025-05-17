From: "Julia Mertz" <info@juliamertz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aptakube: init at 1.11.10
Date: Sat, 17 May 2025 12:17:03 +0000
Message-ID: <407913.patch.d9797a40c8f6@nixpkgs.nixlore.dev>
In-Reply-To: <407913@nixpkgs.nixlore.dev>
References: <407913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407913/commits/d9797a40c8f65cb1b5b4b05f35a4638f18ac2400
X-GitHub-Login: juliamertz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aptakube/darwin.nix  | 36 +++++++++++++++++++++++
 pkgs/by-name/ap/aptakube/linux.nix   | 43 ++++++++++++++++++++++++++++
 pkgs/by-name/ap/aptakube/package.nix | 34 ++++++++++++++++++++++
 3 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/ap/aptakube/darwin.nix
 create mode 100644 pkgs/by-name/ap/aptakube/linux.nix
 create mode 100644 pkgs/by-name/ap/aptakube/package.nix

diff --git a/pkgs/by-name/ap/aptakube/darwin.nix b/pkgs/by-name/ap/aptakube/darwin.nix
new file mode 100644
index 000000000000..a01e8798cddc
--- /dev/null
+++ b/pkgs/by-name/ap/aptakube/darwin.nix
@@ -0,0 +1,36 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+
+  pname,
+  version,
+  meta,
+}:
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    meta
+    ;
+
+  src = fetchurl {
+    url = "https://github.com/aptakube/aptakube/releases/download/${version}/Aptakube_${version}_universal.dmg";
+    sha256 = "sha256-ljVl490cZuIcRSP8RKmf8Eq5D4OibLfuA8SugUlf1Yw=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    undmg $src
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r Aptakube.app $out/Applications/Aptakube.app
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/ap/aptakube/linux.nix b/pkgs/by-name/ap/aptakube/linux.nix
new file mode 100644
index 000000000000..ce14bce74e35
--- /dev/null
+++ b/pkgs/by-name/ap/aptakube/linux.nix
@@ -0,0 +1,43 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  webkitgtk_4_1,
+
+  pname,
+  version,
+  meta,
+}:
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    meta
+    ;
+
+  src = fetchurl {
+    url = "https://github.com/aptakube/aptakube/releases/download/${version}/aptakube_${version}_amd64.deb";
+    sha256 = "sha256-lT8v2nXVfZb5W/FP/ymWjGypQLz7ONlp9+GblMKKXuw=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [ webkitgtk_4_1 ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg -X $src .
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r usr/share usr/bin $out
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/ap/aptakube/package.nix b/pkgs/by-name/ap/aptakube/package.nix
new file mode 100644
index 000000000000..2ff007fed528
--- /dev/null
+++ b/pkgs/by-name/ap/aptakube/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  ...
+}:
+let
+  pname = "aptakube";
+  version = "1.11.10";
+  meta = {
+    homepage = "https://aptakube.com/";
+    description = "Modern, lightweight and multi-cluster Kubernetes GUI";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.juliamertz ];
+    platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+in
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix {
+    inherit
+      pname
+      version
+      meta
+      ;
+  }
+else
+  callPackage ./linux.nix {
+    inherit
+      pname
+      version
+      meta
+      ;
+  }
