From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] serie: init at 0.1.0
Date: Mon, 29 Jul 2024 11:41:13 +0000
Message-ID: <330843.patch.4ac9a94b6e59@nixpkgs.nixlore.dev>
In-Reply-To: <330843@nixpkgs.nixlore.dev>
References: <330843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330843/commits/4ac9a94b6e59af24cabe89b9f2b754bd0a007ef8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/se/serie/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/se/serie/package.nix

diff --git a/pkgs/by-name/se/serie/package.nix b/pkgs/by-name/se/serie/package.nix
new file mode 100644
index 000000000000..2bd45a2292bd
--- /dev/null
+++ b/pkgs/by-name/se/serie/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "serie";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "lusingander";
+    repo = "serie";
+    rev = "v${version}";
+    hash = "sha256-81DXu5SSL5TWtnIDBWCWlatRtEL00h4vOnRA0HuTInQ=";
+  };
+
+  cargoHash = "sha256-Vx3UGsWvudW33CFGU8rS+QCANxG7aXBf0zkYJxcUVps=";
+
+  buildInputs = lib.optionals stdenv.isDarwin (
+    with darwin.apple_sdk.frameworks;
+    [
+      CoreGraphics
+      AppKit
+    ]
+  );
+
+  # requires a git repository
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A rich git commit graph in your terminal, like magic";
+    homepage = "https://github.com/lusingander/serie";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ matthiasbeyer ];
+    mainProgram = "serie";
+  };
+}
