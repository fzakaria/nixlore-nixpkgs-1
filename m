From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/41] surfer: install desktop entry and AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:49 +0000
Message-ID: <574150.patch.1c67f813fd9b@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/1c67f813fd9bd5e736bc7f462e15bb413ca8ff32
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/su/surfer/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
index 6831632d144d..35f321404bb9 100644
--- a/pkgs/by-name/su/surfer/package.nix
+++ b/pkgs/by-name/su/surfer/package.nix
@@ -59,6 +59,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Avoid the network attempt from skia. See: https://github.com/cargo2nix/cargo2nix/issues/318
   doCheck = false;
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 surfer/assets/com.gitlab.surferproject.surfer.desktop -t $out/share/applications
+    install -Dm644 surfer/assets/com.gitlab.surferproject.surfer.metainfo.xml -t $out/share/metainfo
+    install -Dm644 surfer/assets/com.gitlab.surferproject.surfer.png -t $out/share/icons/hicolor/256x256/apps
+  '';
+
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/surfer \
       --prefix PATH : ${lib.makeBinPath [ zenity ]}
