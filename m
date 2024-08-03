From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switcheroo: add missing imagemagick dependency
Date: Sat, 03 Aug 2024 17:04:36 +0000
Message-ID: <332027.patch.2f27f57ad895@nixpkgs.nixlore.dev>
In-Reply-To: <332027@nixpkgs.nixlore.dev>
References: <332027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332027/commits/2f27f57ad8957959e0d6e83cda07cc75acdf074a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7985734e0fafdba50aded28b956074699d7ad433)
---
 pkgs/by-name/sw/switcheroo/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
index aa132910b1c2..85b794ed1d42 100644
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
