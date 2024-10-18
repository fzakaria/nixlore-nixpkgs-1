From: "Wout Swinkels" <github@woutswinkels.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tpi: init at 1.0.6
Date: Fri, 18 Oct 2024 12:04:39 +0000
Message-ID: <349522.patch.56f7815a1f2c@nixpkgs.nixlore.dev>
In-Reply-To: <349522@nixpkgs.nixlore.dev>
References: <349522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349522/commits/56f7815a1f2cc77084746c146dd911b5649b3fed
X-GitHub-Login: WoutSwinkels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpi/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/tp/tpi/package.nix

diff --git a/pkgs/by-name/tp/tpi/package.nix b/pkgs/by-name/tp/tpi/package.nix
new file mode 100644
index 000000000000..bd9965029ea6
--- /dev/null
+++ b/pkgs/by-name/tp/tpi/package.nix
@@ -0,0 +1,26 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tpi";
+  version = "1.0.6";
+
+  src = fetchFromGitHub {
+    owner = "turing-machines";
+    repo = "tpi";
+    rev = "v${version}";
+    hash = "sha256-rkqkb3iJL4obHjTkGEUbVPJmUmfT9KKP4yoQ71cbpKs=";
+  };
+
+  cargoHash = "sha256-hSWDr1XuD6x96QV2QIdhGPQ00Sg7G5O5bkFNTdUx0ug=";
+
+  meta = {
+    description = "CLI tool to control your Turing Pi 2 board";
+    homepage = "https://github.com/turing-machines/tpi";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ WoutSwinkels ];
+    mainProgram = "tpi";
+  };
+}
