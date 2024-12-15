From: "Ben Pye" <ben@curlybracket.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] y-cruncher: init at 0.8.5.9543
Date: Sun, 15 Dec 2024 04:49:44 +0000
Message-ID: <365296.patch.1829af8582ed@nixpkgs.nixlore.dev>
In-Reply-To: <365296@nixpkgs.nixlore.dev>
References: <365296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365296/commits/1829af8582eda4977f89ba0bb0efefe62a01f1e2
X-GitHub-Login: benpye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/y-/y-cruncher/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/y-/y-cruncher/package.nix

diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
new file mode 100644
index 000000000000..8aa10532f93a
--- /dev/null
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "y-cruncher";
+  version = "0.8.5.9543";
+
+  src = fetchurl {
+    url = "http://www.numberworld.org/y-cruncher/y-cruncher%20v${version}-static.tar.xz";
+    hash = "sha256-AwbJZnvNm3SLIZpSgtYScSm4zAuFocX/NbiD87CAxog=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -r y-cruncher Binaries $out/lib
+
+    # Strip executable bit from data files
+    chmod -x $out/lib/Binaries/*.txt $out/lib/Binaries/Digits/*.txt
+
+    mkdir -p $out/bin
+    ln -s $out/lib/y-cruncher $out/bin/y-cruncher
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Multi-threaded application to compute mathematical constants";
+    homepage = "http://www.numberworld.org/y-cruncher/";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ benpye ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "y-cruncher";
+  };
+}
