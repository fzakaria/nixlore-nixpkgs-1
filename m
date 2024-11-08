From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apftool-rs: init at 0-unstable-2024-01-05
Date: Fri, 08 Nov 2024 05:10:15 +0000
Message-ID: <354398.patch.b80bab4b7dcf@nixpkgs.nixlore.dev>
In-Reply-To: <354398@nixpkgs.nixlore.dev>
References: <354398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354398/commits/b80bab4b7dcf3892816966f72121dbc4db40daf4
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apftool-rs/package.nix | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ap/apftool-rs/package.nix

diff --git a/pkgs/by-name/ap/apftool-rs/package.nix b/pkgs/by-name/ap/apftool-rs/package.nix
new file mode 100644
index 000000000000..101b0e09ab1f
--- /dev/null
+++ b/pkgs/by-name/ap/apftool-rs/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "apftool-rs";
+  version = "0-unstable-2024-01-05";
+
+  src = fetchFromGitHub {
+    owner = "suyulin";
+    repo = "apftool-rs";
+    rev = "92d8a1b88cb79a53f9e4a70fecee481710d3565b";
+    hash = "sha256-0+eKxaLKZBRLdydXxUbifFfFncAbthUn7AB8QieWaXM=";
+  };
+
+  cargoHash = "sha256-6lYokd0jwpBWCQ+AbN6ptZYXGcy41GHPbnTELUjPbyA=";
+
+  meta = {
+    description = "About Tools for Rockchip image unpack tool";
+    mainProgram = "apftool-rs";
+    homepage = "https://github.com/suyulin/apftool-rs";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ colemickens ];
+    platforms = lib.platforms.linux;
+  };
+}
