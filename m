From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init xremap-kde 0.8.14
Date: Sat, 03 Feb 2024 13:39:03 +0000
Message-ID: <286064.patch.eb2a3fc0e102@nixpkgs.nixlore.dev>
In-Reply-To: <286064@nixpkgs.nixlore.dev>
References: <286064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286064/commits/eb2a3fc0e102b252881b0230f66c8b932389524f
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xremap-kde/package.nix | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/xr/xremap-kde/package.nix

diff --git a/pkgs/by-name/xr/xremap-kde/package.nix b/pkgs/by-name/xr/xremap-kde/package.nix
new file mode 100644
index 000000000000..28cdaf4d7420
--- /dev/null
+++ b/pkgs/by-name/xr/xremap-kde/package.nix
@@ -0,0 +1,28 @@
+{ rustPlatform, fetchFromGitHub, lib }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "xremap-kde";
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
+  cargoBuildFlags = [
+    "--features kde"
+  ];
+
+  meta = with lib; {
+    description = "Key remapper for X11 and Wayland";
+    homepage = "https://github.com/k0kubun/xremap";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ mlyxshi ];
+    mainProgram = "xremap";
+  };
+}
