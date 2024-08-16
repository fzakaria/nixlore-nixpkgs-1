From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Positron: init at 2024.08.0-31
Date: Fri, 16 Aug 2024 10:18:26 +0000
Message-ID: <335078.patch.8549e759812c@nixpkgs.nixlore.dev>
In-Reply-To: <335078@nixpkgs.nixlore.dev>
References: <335078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335078/commits/8549e759812cb4e8b35779e6f99d40ad7978cead
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/po/positron/package.nix

diff --git a/pkgs/by-name/po/positron/package.nix b/pkgs/by-name/po/positron/package.nix
new file mode 100644
index 000000000000..3d891f5f4811
--- /dev/null
+++ b/pkgs/by-name/po/positron/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  dpkg,
+  fetchurl,
+}:
+
+stdenv.mkDerivation rec {
+
+  pname = "positron";
+  version = "2024.08.0-31";
+  POSITRON_VERSION_MAJOR = lib.versions.major version;
+  POSITRON_VERSION_MINOR = lib.versions.minor version;
+  POSITRON_VERSION_PATCH = lib.versions.patch version;
+  POSITRON_VERSION_SUFFIX = "+" + toString (lib.tail (lib.splitString "+" version));
+
+  outputs = [ "out" ];
+
+  src = fetchurl {
+    url = "https://github.com/posit-dev/positron/releases/download/${version}/Positron-${version}.deb";
+    hash = "sha256-8LckYQ++uv8fOHOBLaPAJfcJM0/Fc6YMKhAsXHFI/nY=";
+  };
+
+  nativeBuildInputs = [ dpkg ];
+
+  unpackPhase = "
+    runHook preUnpack
+
+    # The deb file contains a setuid binary, so 'dpkg -x' doesn't work here
+    dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
+    runHook postUnpack
+    ";
+
+  installPhase = "
+    runHook preInstall
+
+    mkdir -p $out $out/bin $out/share
+
+    mv usr/share/* $out/share/
+
+    ln -s $out/share/positron/bin/positron $out/bin/positron
+
+    runHook postInstall
+    ";
+
+  meta = {
+    description = "Positron, a next-generation data science IDE";
+    longDescription = ''
+      Positron is an extensible, polyglot IDE built by Posit PBC.
+    '';
+    homepage = "https://github.com/posit-dev/positron";
+    license = lib.licenses.elastic20;
+    maintainers = with lib.maintainers; [ b-rodrigues ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
