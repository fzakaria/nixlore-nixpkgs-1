From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] openmeters: install desktop entry
Date: Sat, 12 Dec 2026 17:28:29 +0000
Message-ID: <601434.patch.8f935e363112@nixpkgs.nixlore.dev>
In-Reply-To: <601434@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434/commits/8f935e363112d9f5989acde4fd87716b924251de
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/op/openmeters/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix
index dbdc14ed215f..33341f57cfb0 100644
--- a/pkgs/by-name/op/openmeters/package.nix
+++ b/pkgs/by-name/op/openmeters/package.nix
@@ -39,6 +39,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
   ];
 
+  postInstall = ''
+    install -Dm644 misc/openmeters.desktop -t $out/share/applications
+    install -Dm644 misc/openmeters.svg -t $out/share/icons/hicolor/scalable/apps
+  '';
+
   postFixup = ''
     patchelf --add-rpath '${
       lib.makeLibraryPath [
