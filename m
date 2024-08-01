From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-go-hashpb: init at 0.3.1
Date: Thu, 01 Aug 2024 04:18:59 +0000
Message-ID: <331450.patch.b64185b20e37@nixpkgs.nixlore.dev>
In-Reply-To: <331450@nixpkgs.nixlore.dev>
References: <331450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331450/commits/b64185b20e3735c3367369d3525b7533fc8c404d
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #290460
---
 .../pr/protoc-gen-go-hashpb/package.nix       | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-go-hashpb/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-go-hashpb/package.nix b/pkgs/by-name/pr/protoc-gen-go-hashpb/package.nix
new file mode 100644
index 000000000000..2c625f5525bd
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-go-hashpb/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "protoc-gen-go-hashpb";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "cerbos";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-LUyqFN9Ahn391jS6KP0ehwfhoEXnQk0jDwdfur7t7Dw=";
+  };
+
+  vendorHash = "sha256-wCb9iyZRwAtCLB4cq0MsV6/jpD9OBolSbb72eKeIN4s=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "github.com/cerbos/protoc-gen-go-hashpb/internal/generator.Version=${version}"
+  ];
+
+  subPackages = [ "." ];
+
+  meta = {
+    description = "A protobuf plugin to generate hash functions for messages";
+    homepage = "https://github.com/cerbos/protoc-gen-go-hashpb";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ urandom ];
+  };
+}
