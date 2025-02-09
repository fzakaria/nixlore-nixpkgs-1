From: "Patrick Widmer" <patrick.widmer@ergon.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-grpc-java: init at 1.70.0
Date: Sun, 09 Feb 2025 08:46:44 +0000
Message-ID: <380563.patch.fdadde50d440@nixpkgs.nixlore.dev>
In-Reply-To: <380563@nixpkgs.nixlore.dev>
References: <380563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380563/commits/fdadde50d440581db4d18f7cde91499e11ae8586
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/protoc-gen-grpc-java/default.nix       | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-grpc-java/default.nix

diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java/default.nix b/pkgs/by-name/pr/protoc-gen-grpc-java/default.nix
new file mode 100644
index 000000000000..fff028a1e530
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-grpc-java/default.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  protobuf,
+  autoPatchelfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "protoc-gen-grpc-java";
+  version = "1.70.0";
+
+  src =
+    let
+      system =
+        {
+          "x86_64-linux" = "linux-x86_64";
+          "aarch64-linux" = "linux-aarch_64";
+          "x86_64-darwin" = "osx-x86_64";
+          "aarch64-darwin" = "osx-aarch_64";
+        }
+        .${stdenv.hostPlatform.system};
+    in
+    with finalAttrs;
+    fetchurl {
+      url = "https://repo1.maven.org/maven2/io/grpc/${pname}/${version}/${pname}-${version}-${system}.exe";
+      hash = "sha256-NjP0iznsJAtpIFxjCpt9o+Jt/knxI3MGIAhAStGCPLw=";
+    };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    protobuf
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -m755 -D $src $out/bin/protoc-gen-grpc-java
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Protobuf plugin for generating Java code";
+    homepage = "https://github.com/grpc/grpc-java";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ patwid ];
+  };
+})
