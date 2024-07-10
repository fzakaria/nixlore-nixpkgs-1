From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paup: init at 4.0a169
Date: Wed, 10 Jul 2024 21:53:15 +0000
Message-ID: <326199.patch.2b8abed1f3c5@nixpkgs.nixlore.dev>
In-Reply-To: <326199@nixpkgs.nixlore.dev>
References: <326199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326199/commits/2b8abed1f3c5f5f184c30fa0a2e9cff3519d833c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paup/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/pa/paup/package.nix

diff --git a/pkgs/by-name/pa/paup/package.nix b/pkgs/by-name/pa/paup/package.nix
new file mode 100644
index 000000000000..62bb5206587a
--- /dev/null
+++ b/pkgs/by-name/pa/paup/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  curl,
+  gfortran,
+  zlib,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "paup";
+  version = "4.0a168";
+
+  src = fetchurl {
+    url = "http://phylosolutions.com/paup-test/paup4a168_centos64.gz";
+    hash = "sha256-41dZswlrIQ05f1zJzId78DKmPf0QH1SfrexzvCAUxq8=";
+  };
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    gunzip -c $src > paup
+
+    runHook postUnpack
+  '';
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [
+    curl
+    gfortran
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 paup -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A software package for inferring evolutionary trees";
+    homepage = "http://phylosolutions.com/paup-test/";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    mainProgram = "paup";
+    platforms = [ "x86_64-linux" ];
+  };
+}
