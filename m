From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openpgp-card-tools: 0.11.3 -> 0.11.4
Date: Tue, 15 Oct 2024 17:38:04 +0000
Message-ID: <348843.patch.74d204165320@nixpkgs.nixlore.dev>
In-Reply-To: <348843@nixpkgs.nixlore.dev>
References: <348843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348843/commits/74d20416532003953467222683f6f020cf6b1c6d
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/openpgp-card/openpgp-card-tools/compare/v0.11.3...v0.11.4
---
 pkgs/by-name/op/openpgp-card-tools/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openpgp-card-tools/package.nix b/pkgs/by-name/op/openpgp-card-tools/package.nix
index 03d828204449..db1e140f583f 100644
--- a/pkgs/by-name/op/openpgp-card-tools/package.nix
+++ b/pkgs/by-name/op/openpgp-card-tools/package.nix
@@ -4,6 +4,7 @@
 , fetchFromGitea
 , pkg-config
 , pcsclite
+, dbus
 , testers
 , openpgp-card-tools
 , darwin
@@ -11,21 +12,21 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "openpgp-card-tools";
-  version = "0.11.3";
+  version = "0.11.4";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "openpgp-card";
     repo = "openpgp-card-tools";
     rev = "v${version}";
-    hash = "sha256-htFhNzBuinj9qiTzcW0eia74jvCT/+9b1aLli594JJQ=";
+    hash = "sha256-XW9UYI588ZQGtBvsElFc2FF2GdYD2kZ2qbr51i3JE3w=";
   };
 
-  cargoHash = "sha256-I2ExtUUM0ZJyhtyzP+IsgiMPMUFVHqPiMHFlvuUMjRc=";
+  cargoHash = "sha256-qpUWy/YTel+xwq2SdilyAyURKxqAYw7hYdQ+fPYtfHk=";
 
   nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
 
-  buildInputs = [ pcsclite ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  buildInputs = [ pcsclite dbus ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.PCSC
     darwin.apple_sdk.frameworks.Security
   ];
