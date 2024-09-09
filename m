From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smd: init at 0.5.0
Date: Mon, 09 Sep 2024 10:55:58 +0000
Message-ID: <340742.patch.0f70aa4c72d9@nixpkgs.nixlore.dev>
In-Reply-To: <340742@nixpkgs.nixlore.dev>
References: <340742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340742/commits/0f70aa4c72d9f77c1b15f9f55c5ceb41632e16b2
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/see/package.nix | 39 +++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/se/see/package.nix

diff --git a/pkgs/by-name/se/see/package.nix b/pkgs/by-name/se/see/package.nix
new file mode 100644
index 000000000000..6e74bb116dc7
--- /dev/null
+++ b/pkgs/by-name/se/see/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  perl,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "see";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "guilhermeprokisch";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-4BVnM3SYDHsfjMsrzdFNuQ2jF5nQKa1+QH4Jf4HsXvg=";
+  };
+
+  cargoHash = "sha256-kQkrn7s5UuNSHkAM+hk8mFWDpnHtt8UcyyXGr1m4xkg=";
+
+  nativeBuildInputs = [
+    pkg-config
+    perl
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = {
+    description = "Cute cat(1) for the terminal with advanced code viewing, Markdown rendering, 🌳 tree-sitter syntax highlighting, and more.";
+    longDescription = "see is a powerful file visualization tool for the terminal, offering advanced code viewing capabilities, Markdown rendering, and more. It provides syntax highlighting, emoji support, and image rendering capabilities, offering a visually appealing way to view various file types directly in your console.";
+    homepage = "https://github.com/guilhermeprokisch/see";
+    license = lib.licenses.mit;
+    mainProgram = "see";
+    maintainers = with lib.maintainers; [ louis-thevenet ];
+  };
+}
