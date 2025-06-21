From: "ixhbinphoenix" <phoenix@ixhby.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixelpwnr: init at version 0.1.0
Date: Sat, 21 Jun 2025 16:39:48 +0000
Message-ID: <418792.patch.c9fe687e9377@nixpkgs.nixlore.dev>
In-Reply-To: <418792@nixpkgs.nixlore.dev>
References: <418792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418792/commits/c9fe687e9377d2db8bb2e454e66152785a79af2d
X-GitHub-Login: ixhbinphoenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelpwnr/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixelpwnr/package.nix

diff --git a/pkgs/by-name/pi/pixelpwnr/package.nix b/pkgs/by-name/pi/pixelpwnr/package.nix
new file mode 100644
index 000000000000..cd7c023ce86e
--- /dev/null
+++ b/pkgs/by-name/pi/pixelpwnr/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pixelpwnr";
+  version = "0.1.0-unstable-2024-12-30";
+
+  src = fetchFromGitHub {
+    owner = "timvisee";
+    repo = "pixelpwnr";
+    rev = "0019afb86bbb3c0d29f9a7bacfd7ab0049506cee";
+    hash = "sha256-VwQndSgvuD/bktA6REdQVIuVPFnicgVoYNU1wPZZzb0=";
+  };
+
+  cargoHash = "sha256-jO9vyfIGVXW0ZA4ET4YnM8oTlWHpSIMg35z7B3anbAA=";
+
+  meta = {
+    description = "Insanely fast pixelflut client for images and animations written in Rust";
+    homepage = "https://github.com/timvisee/pixelpwnr";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.ixhby ];
+    platforms = lib.platforms.linux;
+    mainProgram = "pixelpwnr";
+  };
+})
