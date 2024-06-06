From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] piped-proxy: init at 0-unstable-2024-07-13
Date: Thu, 06 Jun 2024 20:05:36 +0000
Message-ID: <317817.patch.918ac71ab527@nixpkgs.nixlore.dev>
In-Reply-To: <317817@nixpkgs.nixlore.dev>
References: <317817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317817/commits/918ac71ab5277ec9377c21c3fe89d668c71cf5a8
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piped-proxy/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/pi/piped-proxy/package.nix

diff --git a/pkgs/by-name/pi/piped-proxy/package.nix b/pkgs/by-name/pi/piped-proxy/package.nix
new file mode 100644
index 000000000000..584c7558ffeb
--- /dev/null
+++ b/pkgs/by-name/pi/piped-proxy/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage {
+  pname = "piped-proxy";
+  version = "0-unstable-2024-07-13";
+
+  src = fetchFromGitHub {
+    owner = "TeamPiped";
+    repo = "piped-proxy";
+    rev = "91ad17aeb3cc21b011dd7cb6cadffdb9f15db196";
+    hash = "sha256-6hFq68VL2BhEzfU/R9TeMMR7vP29bVX9/Ci3zOz4onE=";
+  };
+
+  cargoHash = "sha256-d13I/YBbyms6MoXXcKkE6P3n9Tu7I2X1HP0eZHlhbuI=";
+
+  meta = {
+    description = "A proxy for Piped written in Rust";
+    homepage = "https://github.com/TeamPiped/piped-proxy";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [defelo];
+  };
+}
