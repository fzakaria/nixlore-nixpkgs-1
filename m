From: "0x61nas" <anas.elgarhy.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] otree: init at 0.2.0
Date: Fri, 31 May 2024 21:06:49 +0000
Message-ID: <316252.patch.a4d30f6b0b5b@nixpkgs.nixlore.dev>
In-Reply-To: <316252@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252/commits/a4d30f6b0b5bbe304b56788065108a9ff30bb6e3
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexis Hildebrandt <afh@surryhill.net>
---
 pkgs/by-name/ot/otree/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ot/otree/package.nix

diff --git a/pkgs/by-name/ot/otree/package.nix b/pkgs/by-name/ot/otree/package.nix
new file mode 100644
index 000000000000..2a8340977c3a
--- /dev/null
+++ b/pkgs/by-name/ot/otree/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, stdenv
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "otree";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "fioncat";
+    repo = "otree";
+    rev = "v${version}";
+    hash = "sha256-M6xmz7aK+NNZUDN8NJCUEODwotJ9VeY3bsueFpwjjjs=";
+  };
+
+  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.IOKit;
+
+  cargoLock = {
+    lockFile = src + "/Cargo.lock";
+    outputHashes = {
+      "tui-tree-widget-0.20.0" = "sha256-/uLp63J4FoMT1rMC9cv49JAX3SuPvFWPtvdS8pspsck=";
+    };
+  };
+
+  doCheck = false; # there are no tests
+
+  meta = {
+    description = "Command line tool to view objects (json/yaml/toml) in TUI tree widget";
+    homepage = "https://github.com/fioncat/otree";
+    changelog = "https://github.com/fioncat/otree/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "otree";
+    maintainers = with lib.maintainers; [ anas ];
+    platforms = with lib.platforms; unix ++ windows;
+  };
+}
