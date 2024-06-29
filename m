From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rill: init at 0.46.6
Date: Sat, 29 Jun 2024 17:34:58 +0000
Message-ID: <323429.patch.ba660589411f@nixpkgs.nixlore.dev>
In-Reply-To: <323429@nixpkgs.nixlore.dev>
References: <323429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323429/commits/ba660589411f9b07e4fcfcda48db88c5b610e366
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rill/package.nix | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ri/rill/package.nix

diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
new file mode 100644
index 000000000000..3b13de7997a9
--- /dev/null
+++ b/pkgs/by-name/ri/rill/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, fetchzip
+, autoPatchelfHook
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rill";
+  version = "0.46.6";
+  src = fetchzip {
+    url = "https://github.com/rilldata/rill/releases/download/v${finalAttrs.version}/rill_linux_amd64.zip";
+    hash = "sha256-lrm7OLO6I16QjQejDjsHQQPAKdJhJPuA2JnWs3i49l8=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+      mkdir -p $out/bin
+      cp rill $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.rilldata.com";
+    description = "Effortlessly transforming data sets into powerful, opinionated dashboards using SQL";
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+    platforms = [ "x86_64-linux" ];
+    license = with lib.licenses;[ apsl20 ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "rill";
+  };
+})
