From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] Add translate
Date: Fri, 13 Dec 2024 17:37:41 +0000
Message-ID: <364975.patch.415c3aab2d7e@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/415c3aab2d7e88f4087a909afad59b0079c626eb
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Translate text using the cli
---
 pkgs/by-name/tr/translate/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/tr/translate/package.nix

diff --git a/pkgs/by-name/tr/translate/package.nix b/pkgs/by-name/tr/translate/package.nix
new file mode 100644
index 000000000000..aa4ca9777469
--- /dev/null
+++ b/pkgs/by-name/tr/translate/package.nix
@@ -0,0 +1,33 @@
+{
+  darwin,
+  fetchFromGitHub,
+  lib,
+  libiconv,
+  rustPlatform,
+  stdenv,
+}: let
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "tl";
+    rev = "2e104c44e7afeda9d310acbcad1abb6f2571179a";
+    sha256 = "sha256-WFTB2cQxR8wvdwSzA1yLkEjahrjUWXcJy7tkpRjerBQ=";
+  };
+in
+  rustPlatform.buildRustPackage {
+    pname = "tl";
+    version = "1.0.0";
+    inherit src;
+
+    cargoLock.lockFile = "${src}/Cargo.lock";
+    buildInputs =
+      [libiconv]
+      ++ lib.optional stdenv.hostPlatform.isDarwin
+      darwin.apple_sdk.frameworks.SystemConfiguration;
+
+    meta = with lib; {
+      description = "A cli translator using Google Translate";
+      homepage = "https://github.com/NewDawn0/tl";
+      license = licenses.mit;
+      maintainers = with maintainers; [NewDawn0];
+    };
+  }
