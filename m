From: "diadatp" <git@diadatp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msecli: init at 10.01.012024.00
Date: Fri, 19 Jul 2024 05:30:20 +0000
Message-ID: <328352.patch.a284d741a62a@nixpkgs.nixlore.dev>
In-Reply-To: <328352@nixpkgs.nixlore.dev>
References: <328352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328352/commits/a284d741a62a12931afa3cca71cc9f8d7bf6afbb
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msecli/package.nix | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ms/msecli/package.nix

diff --git a/pkgs/by-name/ms/msecli/package.nix b/pkgs/by-name/ms/msecli/package.nix
new file mode 100644
index 000000000000..6a2991f90ec4
--- /dev/null
+++ b/pkgs/by-name/ms/msecli/package.nix
@@ -0,0 +1,65 @@
+{
+  autoPatchelfHook,
+  buildFHSEnv,
+  fetchurl,
+  lib,
+  stdenv,
+  zlib,
+}:
+
+let
+  pname = "msecli";
+  version = "10.01.012024.00";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20240916144249/https://www.micron.com/content/dam/micron/global/public/products/software/storage-executive-software/msecli/msecli-linux.run";
+    hash = "sha256-IszdD/9fAh+JA26bSR1roXSo8LDU/rf4CuRI3HjU1xc=";
+  };
+
+  buildEnv = buildFHSEnv { name = "msecli-buildEnv"; };
+in
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  buildInputs = [ zlib ];
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    cp "$src" ${src.name}
+    chmod +x ${src.name}
+
+    runHook postUnpack
+  '';
+
+  buildPhase = ''
+    runHook prebuild
+
+    # ignore the exit code as the installer
+    # fails at optional steps due to read only FHS
+    ${buildEnv}/bin/${buildEnv.name} -c "./${src.name} --mode unattended --prefix bin || true"
+
+    runHook postbuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -v bin/msecli $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Micron Storage Executive CLI";
+    homepage = "https://www.micron.com/sales-support/downloads/software-drivers/storage-executive-software";
+    license = lib.licenses.unfree;
+    mainProgram = "msecli";
+    maintainers = with lib.maintainers; [ diadatp ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
