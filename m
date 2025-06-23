From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-go-ttrpc: init at 1.2.7
Date: Mon, 23 Jun 2025 11:39:57 +0000
Message-ID: <419234.patch.dbe30c8bc117@nixpkgs.nixlore.dev>
In-Reply-To: <419234@nixpkgs.nixlore.dev>
References: <419234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419234/commits/dbe30c8bc11755edd55f179beb15f0f64f829a92
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/protoc-gen-go-ttrpc/package.nix        | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix b/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
new file mode 100644
index 000000000000..265a85b4ee82
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
@@ -0,0 +1,42 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "protoc-gen-go-ttrpc";
+  version = "1.2.7";
+
+  src = fetchFromGitHub {
+    owner = "containerd";
+    repo = "ttrpc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oQamR59cQrcuw9tervKrf+2vYnweRRNgST8GObFNjTk=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-ecEO3ZM4RWl6fXvCkncetjgUZB4+LBzSFVTgiYO3tOU=";
+
+  subPackages = [
+    "cmd/protoc-gen-go-ttrpc"
+    "cmd/protoc-gen-gogottrpc"
+  ];
+
+  env.CGO_ENABLED = 0;
+  ldflags = [
+    "-s"
+  ];
+
+  meta = {
+    description = "GRPC for low-memory environments";
+    homepage = "https://github.com/containerd/ttrpc";
+    changelog = "https://github.com/containerd/ttrpc/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      charludo
+      katexochen
+    ];
+    mainProgram = "protoc-gen-go-ttrpc";
+  };
+})
