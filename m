From: "Thomas Heijligen" <src@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typship: init at 0.4.2
Date: Wed, 14 May 2025 17:47:47 +0000
Message-ID: <407086.patch.55bae14e5a39@nixpkgs.nixlore.dev>
In-Reply-To: <407086@nixpkgs.nixlore.dev>
References: <407086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407086/commits/55bae14e5a391e6be8589613ba1b69cc38aa4bf5
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typship/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ty/typship/package.nix

diff --git a/pkgs/by-name/ty/typship/package.nix b/pkgs/by-name/ty/typship/package.nix
new file mode 100644
index 000000000000..5b26a4343122
--- /dev/null
+++ b/pkgs/by-name/ty/typship/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "typship";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "sjfhsjfh";
+    repo = "typship";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LDiKAQmzEgzFJH2NAR3FYsO4SmH5uAEOa6I4A0FnwJk=";
+  };
+
+  cargoHash = "sha256-t4Vnww49CnkBSRsAWKxSpJffuUuqFAxqUN0GtoxnKLY=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true; # From the typst package
+  };
+
+  meta = {
+    description = "A Typst package CLI tool";
+    homepage = "https://github.com/sjfhsjfh/typship";
+    license = lib.licenses.mit;
+    changelog = "https://github.com/sjfhsjfh/typship/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ heijligen ];
+  };
+})
