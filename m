From: "David Thievon" <pdkfan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] config-store: init at 1.0.0
Date: Mon, 09 Dec 2024 19:46:03 +0000
Message-ID: <363701.patch.dfdeb3f86c4c@nixpkgs.nixlore.dev>
In-Reply-To: <363701@nixpkgs.nixlore.dev>
References: <363701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363701/commits/dfdeb3f86c4c6a6e1213472a7d65a1cfd6a929f5
X-GitHub-Login: DOD-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: seth <getchoo@tuta.io>
---
 pkgs/by-name/co/config-store/package.nix | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/co/config-store/package.nix

diff --git a/pkgs/by-name/co/config-store/package.nix b/pkgs/by-name/co/config-store/package.nix
new file mode 100644
index 000000000000..af50410e378d
--- /dev/null
+++ b/pkgs/by-name/co/config-store/package.nix
@@ -0,0 +1,30 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "config-store";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "DOD-101";
+    repo = "config-store";
+    tag = "v${version}";
+    hash = "sha256-dmFIB9tVI5/hnI+VKeawFzKi6UJrRis0tpeQE5a5dGU=";
+  };
+
+  cargoHash = "sha256-tEhk6vDan5uaP1vvKanB+juKsGJndrJPP67kudds24s=";
+
+  meta = {
+    description = "Simple key-value store designed to be used from shell scripts written in Rust";
+    homepage = "https://github.com/DOD-101/config-store";
+    mainProgram = "config-store";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ dod-101 ];
+  };
+}
