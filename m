From: "spotdemo4" <me@trev.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protoc-gen-connect-openapi: init at 0.22.1
Date: Mon, 14 Apr 2025 04:01:26 +0000
Message-ID: <398495.patch.bb6653f594a2@nixpkgs.nixlore.dev>
In-Reply-To: <398495@nixpkgs.nixlore.dev>
References: <398495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398495/commits/bb6653f594a2ec75f8c75cb9024aa462292c5c77
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/protoc-gen-connect-openapi/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-connect-openapi/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-connect-openapi/package.nix b/pkgs/by-name/pr/protoc-gen-connect-openapi/package.nix
new file mode 100644
index 000000000000..315bf765b95b
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-connect-openapi/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "protoc-gen-connect-openapi";
+  version = "0.22.1";
+
+  src = fetchFromGitHub {
+    owner = "sudorandom";
+    repo = "protoc-gen-connect-openapi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X4OJUiIC4TycrV1m+pId7BgAm7bN4XxSQ36E9zuaG4M=";
+  };
+
+  vendorHash = "sha256-n+ChIYtt8FkSWWoEor2KssoOb0k6rClyykKHJO60Xvg=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Protobuf plugin for generating OpenAPI specs matching the Connect RPC interface";
+    mainProgram = "protoc-gen-connect-openapi";
+    homepage = "https://github.com/sudorandom/protoc-gen-connect-openapi";
+    changelog = "https://github.com/sudorandom/protoc-gen-connect-openapi/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      spotdemo4
+    ];
+    platforms = lib.platforms.all;
+  };
+})
