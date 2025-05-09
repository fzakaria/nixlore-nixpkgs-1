From: "nomaterials" <nomaterials@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mini-redis: init at 0.4.1
Date: Fri, 09 May 2025 15:40:03 +0000
Message-ID: <405626.patch.9a15303309de@nixpkgs.nixlore.dev>
In-Reply-To: <405626@nixpkgs.nixlore.dev>
References: <405626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405626/commits/9a15303309ded61cf7e73d28645fbff92e8708d0
X-GitHub-Login: no-materials
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mini-redis: init at 0.4.1

mini-redis: cleanup
---
 pkgs/by-name/mi/mini-redis/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/mi/mini-redis/package.nix

diff --git a/pkgs/by-name/mi/mini-redis/package.nix b/pkgs/by-name/mi/mini-redis/package.nix
new file mode 100644
index 000000000000..3b87457ed68c
--- /dev/null
+++ b/pkgs/by-name/mi/mini-redis/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mini-redis";
+  version = "0.4.1";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    sha256 = "sha256-vYphaQNMAHajod5oT/T3VJ12e6Qk5QOa5LQz6KsXvm8=";
+  };
+
+  cargoHash = "sha256-oGyJxNzJX7PwMkDoT9Tb3xF0vWgQwuyIjKPgEkbPKyI=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  doCheck = false;
+
+  meta = {
+    description = "Incomplete, idiomatic implementation of a Redis client and server built with Tokio, for learning purposes";
+    homepage = "https://github.com/tokio-rs/mini-redis";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nomaterials ];
+    mainProgram = "mini-redis-cli";
+  };
+})
