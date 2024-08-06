From: "qwqawawow" <40905037+qwqawawow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sniffnet: add libxkbcommon to rpath (#332383)
Date: Tue, 06 Aug 2024 09:34:43 +0000
Message-ID: <332677.patch.a39108dda732@nixpkgs.nixlore.dev>
In-Reply-To: <332677@nixpkgs.nixlore.dev>
References: <332677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332677/commits/a39108dda73224f0004b8b399ad3c2f524320397
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 743e8e20a07befc5b88319779527c34f63d70723)
---
 pkgs/applications/networking/sniffnet/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sniffnet/default.nix b/pkgs/applications/networking/sniffnet/default.nix
index def0f5900ba1..5c788a3e9d71 100644
--- a/pkgs/applications/networking/sniffnet/default.nix
+++ b/pkgs/applications/networking/sniffnet/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , pkg-config
 , libpcap
+, libxkbcommon
 , openssl
 , stdenv
 , alsa-lib
@@ -62,7 +63,7 @@ rustPlatform.buildRustPackage rec {
 
   postFixup = lib.optionalString stdenv.isLinux ''
     patchelf $out/bin/sniffnet \
-      --add-rpath ${lib.makeLibraryPath [ vulkan-loader xorg.libX11 ]}
+      --add-rpath ${lib.makeLibraryPath [ vulkan-loader xorg.libX11 libxkbcommon ]}
   '';
 
   meta = with lib; {
