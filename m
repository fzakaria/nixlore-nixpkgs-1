From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixelpwnr: init at unstable-2023-12-30
Date: Sun, 26 May 2024 14:53:51 +0000
Message-ID: <314867.patch.6af83985dbd9@nixpkgs.nixlore.dev>
In-Reply-To: <314867@nixpkgs.nixlore.dev>
References: <314867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314867/commits/6af83985dbd9e8dd817845c9015363d8762e75aa
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelpwnr/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixelpwnr/package.nix

diff --git a/pkgs/by-name/pi/pixelpwnr/package.nix b/pkgs/by-name/pi/pixelpwnr/package.nix
new file mode 100644
index 000000000000..6dadbba9ffff
--- /dev/null
+++ b/pkgs/by-name/pi/pixelpwnr/package.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage {
+  pname = "pixelpwnr";
+  version = "unstable-2023-12-30";
+
+  src = fetchFromGitHub {
+    owner = "timvisee";
+    repo = "pixelpwnr";
+    rev = "38ce0f0c43b5072e35c19048dbe12301614f25ca";
+    hash = "sha256-feSrwo8ey9+/gU12QmuBLlqGeWXK23ouZkVYzGPli2E=";
+  };
+
+  cargoHash = "sha256-n2lUpzb8yQRBXuT5lF276XAHc95G0WzGny9H4IOO8Ng=";
+
+  meta = with lib; {
+    homepage = "https://timvisee.com/projects/pixelpwnr";
+    description =
+      "Insanely fast pixelflut client for images and animations written in Rust";
+    license = licenses.gpl3;
+    mainProgram = "pixelpwnr";
+  };
+}
