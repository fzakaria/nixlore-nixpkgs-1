From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xremap: init at 0.8.14
Date: Tue, 23 Jan 2024 18:03:19 +0000
Message-ID: <283278.patch.267e5b350f56@nixpkgs.nixlore.dev>
In-Reply-To: <283278@nixpkgs.nixlore.dev>
References: <283278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283278/commits/267e5b350f5611ef62c7ff2c88b0f88b42b0d57a
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xremap/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/xr/xremap/package.nix

diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
new file mode 100644
index 000000000000..6339cfcce929
--- /dev/null
+++ b/pkgs/by-name/xr/xremap/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  stdenv,
+  wayland,
+  kdeSupport ? true,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "xremap";
+  version = "0.8.14";
+
+  src = fetchFromGitHub {
+    owner = "k0kubun";
+    repo = "xremap";
+    rev = "v${version}";
+    hash = "sha256-GexVY76pfmHalJPiCfVe9C9CXtlojG/H6JjOiA0GF1c=";
+  };
+
+  cargoHash = "sha256-ABzt8PMsas9+NRvpgtZlsoYjjvwpU8f6lqhceHxq91M=";
+
+  cargoBuildFlags = lib.optional kdeSupport "--features kde";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    wayland
+  ];
+
+  meta = with lib; {
+    description = "Key remapper for X11 and Wayland";
+    homepage = "https://github.com/k0kubun/xremap";
+    changelog = "https://github.com/k0kubun/xremap/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    mainProgram = "xremap";
+    maintainers = with maintainers; [ _0x4A6F ];
+    platforms = platforms.linux;
+  };
+}
