From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/41] cc-switch: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:17 +0000
Message-ID: <574150.patch.71517181cba5@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/71517181cba5d25c2d93ba1c6a89b47eef343d03
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/cc/cc-switch/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
index a5b69997885b..25391dd679fa 100644
--- a/pkgs/by-name/cc/cc-switch/package.nix
+++ b/pkgs/by-name/cc/cc-switch/package.nix
@@ -113,10 +113,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Proxy tests bind to local addresses
   __darwinAllowLocalNetworking = true;
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p "$out/bin"
-    makeWrapper "$out/Applications/CC Switch.app/Contents/MacOS/cc-switch" "$out/bin/cc-switch"
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p "$out/bin"
+      makeWrapper "$out/Applications/CC Switch.app/Contents/MacOS/cc-switch" "$out/bin/cc-switch"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 flatpak/com.ccswitch.desktop.metainfo.xml -t $out/share/metainfo
+    '';
 
   passthru.updateScript = nix-update-script { };
 
