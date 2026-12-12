From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] pw-viz: install desktop entry
Date: Sat, 12 Dec 2026 17:28:30 +0000
Message-ID: <601434.patch.479d1193766c@nixpkgs.nixlore.dev>
In-Reply-To: <601434@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434/commits/479d1193766ccbec2a8678379671717e838f866f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/pw/pw-viz/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pw/pw-viz/package.nix b/pkgs/by-name/pw/pw-viz/package.nix
index 38a292c6d20b..5cc78f804769 100644
--- a/pkgs/by-name/pw/pw-viz/package.nix
+++ b/pkgs/by-name/pw/pw-viz/package.nix
@@ -50,6 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxrandr
   ];
 
+  postInstall = ''
+    install -Dm644 assets/pw-viz.desktop -t $out/share/applications
+  '';
+
   postFixup = ''
     patchelf $out/bin/pw-viz \
       --add-rpath ${
