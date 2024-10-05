From: "pwnwriter" <hey@pwnwriter.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] x4: init at 0.1.0
Date: Sat, 05 Oct 2024 20:57:27 +0000
Message-ID: <346736.patch.580df3ef0eef@nixpkgs.nixlore.dev>
In-Reply-To: <346736@nixpkgs.nixlore.dev>
References: <346736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346736/commits/580df3ef0eef562a17a60dccd5ebb16321b2b7ba
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x4/x4/package.nix | 50 ++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/x4/x4/package.nix

diff --git a/pkgs/by-name/x4/x4/package.nix b/pkgs/by-name/x4/x4/package.nix
new file mode 100644
index 000000000000..d0c153b4c5a2
--- /dev/null
+++ b/pkgs/by-name/x4/x4/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  zlib,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "x4";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "pwnwriter";
+    repo = "x4";
+    rev = "v${version}";
+    hash = "sha256-IF+8lu56fzYM79p7MiNpVLFIs2GKPlzw5pNXD/hT6BM=";
+  };
+
+  cargoHash = "sha256-p3iMqnRW/quk2AHr2nLgOTvtshZ+xo6DGvWDsDj+bvU=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      openssl
+      zlib
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+    ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  meta = {
+    description = "Execute shell commands to server(s) via ssh protocol";
+    homepage = "https://github.com/pwnwriter/x4";
+    changelog = "https://github.com/pwnwriter/x4/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pwnwriter ];
+    mainProgram = "x4";
+  };
+}
