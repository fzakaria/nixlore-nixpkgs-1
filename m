From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ma: init at version 11
Date: Wed, 19 Mar 2025 12:03:42 +0000
Message-ID: <391265.patch.cb118bae7b2b@nixpkgs.nixlore.dev>
In-Reply-To: <391265@nixpkgs.nixlore.dev>
References: <391265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391265/commits/cb118bae7b2b33d7de28069067868681f448cd24
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://call-with-current-continuation.org/ma/ma.html
---
 pkgs/by-name/ma/ma/package.nix | 46 ++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ma/ma/package.nix

diff --git a/pkgs/by-name/ma/ma/package.nix b/pkgs/by-name/ma/ma/package.nix
new file mode 100644
index 000000000000..50063cca5c35
--- /dev/null
+++ b/pkgs/by-name/ma/ma/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  tclPackages,
+  fetchurl,
+}:
+
+stdenv.mkDerivation {
+  pname = "ma";
+  version = "11";
+
+  src = fetchurl {
+    url = "http://call-with-current-continuation.org/ma/ma.tar.gz";
+    hash = "sha256-1UVxXbN2jSNm13BjyoN3jbKtkO3DUEEHaDOC2Ibbxf4=";
+  };
+
+  buildInputs = [
+    tclPackages.tk
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    ./build
+    for f in B ma ma-eval; do
+      substituteInPlace $f --replace-fail \
+        'set exec_prefix ""' "set exec_prefix \"$out/bin/\""
+    done
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dt $out/bin \
+      B awd ma ma-eval plumb pty win
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "minimalistic variant of the Acme editor";
+    homepage = "http://call-with-current-continuation.org/ma/ma.html";
+    mainProgram = "ma";
+    maintainers = with lib.maintainers; [ ehmry ];
+    license = lib.licenses.free;
+    inherit (tclPackages.tk.meta) platforms;
+  };
+}
