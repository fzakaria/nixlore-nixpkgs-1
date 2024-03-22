From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] github-desktop: add missing phase hooks
Date: Fri, 22 Mar 2024 15:44:27 +0000
Message-ID: <298087.patch.6163c182cfe1@nixpkgs.nixlore.dev>
In-Reply-To: <298087@nixpkgs.nixlore.dev>
References: <298087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298087/commits/6163c182cfe1baf3c223ea4f29db8df116796aae
X-GitHub-Login: andersrh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/github-desktop/default.nix             | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
index d5c46cf29e48..3df312d5a94f 100644
--- a/pkgs/applications/version-management/github-desktop/default.nix
+++ b/pkgs/applications/version-management/github-desktop/default.nix
@@ -52,16 +52,20 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   unpackPhase = ''
+    runHook preUnpack
     mkdir -p $TMP/${finalAttrs.pname} $out/{opt,bin}
     cp $src $TMP/${finalAttrs.pname}.deb
     ar vx ${finalAttrs.pname}.deb
     tar --no-overwrite-dir -xvf data.tar.xz -C $TMP/${finalAttrs.pname}/
+    runHook postUnpack
   '';
 
   installPhase = ''
+    runHook preInstall
     cp -R $TMP/${finalAttrs.pname}/usr/share $out/
     cp -R $TMP/${finalAttrs.pname}/usr/lib/${finalAttrs.pname}/* $out/opt/
     ln -sf $out/opt/${finalAttrs.pname} $out/bin/${finalAttrs.pname}
+    runHook postInstall
   '';
 
   preFixup = ''
