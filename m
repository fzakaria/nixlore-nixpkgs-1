From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rbw: fix darwin build
Date: Mon, 25 Nov 2024 06:21:41 +0000
Message-ID: <358894.patch.68eacce4f7a5@nixpkgs.nixlore.dev>
In-Reply-To: <358894@nixpkgs.nixlore.dev>
References: <358894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358894/commits/68eacce4f7a58a4de6e1b7b843c25a29f0df91c1
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbw/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index 9d7566c7d314..7e3776be7575 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -8,6 +8,7 @@
   installShellFiles,
   darwin,
   bash,
+  apple-sdk_11,
   # rbw-fzf
   withFzf ? false,
   fzf,
@@ -41,6 +42,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs =
     [ bash ] # for git-credential-rbw
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11 # Needs _NSPasteboardTypeFileURL, can be removed once x86_64-darwin defaults to a higher SDK
       darwin.apple_sdk_11_0.frameworks.Security
       darwin.apple_sdk_11_0.frameworks.AppKit
     ];
