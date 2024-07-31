From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switcheroo: add missing imagemagick dependency
Date: Wed, 31 Jul 2024 17:02:05 +0000
Message-ID: <331334.patch.7985734e0faf@nixpkgs.nixlore.dev>
In-Reply-To: <331334@nixpkgs.nixlore.dev>
References: <331334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331334/commits/7985734e0fafdba50aded28b956074699d7ad433
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switcheroo/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
index 632960d70bcc..459f4a93793f 100644
--- a/pkgs/by-name/sw/switcheroo/package.nix
+++ b/pkgs/by-name/sw/switcheroo/package.nix
@@ -6,6 +6,7 @@
 , fetchFromGitLab
 , glib
 , gtk4
+, imagemagick
 , libadwaita
 , meson
 , ninja
@@ -53,6 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
     darwin.apple_sdk.frameworks.Foundation
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ imagemagick ]}"
+    )
+  '';
+
   # Workaround for the gettext-sys issue
   # https://github.com/Koka/gettext-rs/issues/114
   env.NIX_CFLAGS_COMPILE = lib.optionalString
