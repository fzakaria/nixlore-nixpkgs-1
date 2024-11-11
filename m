From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-grpc-java: init at 1.68.1
Date: Mon, 11 Nov 2024 13:56:44 +0000
Message-ID: <355212.patch.046a0f2222c6@nixpkgs.nixlore.dev>
In-Reply-To: <355212@nixpkgs.nixlore.dev>
References: <355212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355212/commits/046a0f2222c6718786d61e45582b104ff0fcbb51
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/grpc/grpc-java/releases/tag/v1.68.1
---
 .../pr/protoc-gen-grpc-java/package.nix       | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-grpc-java/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix b/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
new file mode 100644
index 000000000000..0f6035d78909
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
@@ -0,0 +1,33 @@
+{
+  bazel,
+  buildBazelPackage,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildBazelPackage rec {
+  pname = "protoc-gen-grpc-java";
+  version = "1.68.1";
+
+  src = fetchFromGitHub {
+    owner = "grpc";
+    repo = "grpc-java";
+    rev = "v${version}";
+    hash = "sha256-bkUG33d3cRsyMlFaoKrY1zlmKDGIwBVj4f4DPzdPwh4=";
+  };
+
+  inherit bazel;
+  bazelTargets = [ "compiler:grpc_java_plugin" ];
+  fetchAttrs.sha256 = "sha256-tpvtEInRVG5bgrImtLgZxl8VF442i8sB1GxxOdWxGXg=";
+  buildAttrs.installPhase = "install -D --strip bazel-bin/compiler/grpc_java_plugin $out/bin/protoc-gen-grpc-java";
+  removeRulesCC = false;
+
+  meta = with lib; {
+    description = "gRPC Java Codegen Plugin for Protobuf Compiler";
+    mainProgram = "protoc-gen-grpc-java";
+    homepage = "https://github.com/grpc/grpc-java/blob/master/compiler/README.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ eigengrau ];
+    platforms = platforms.linux;
+  };
+}
