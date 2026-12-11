From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] xmlcopyeditor: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:20:54 +0000
Message-ID: <601005.patch.256e3d773b22@nixpkgs.nixlore.dev>
In-Reply-To: <601005@nixpkgs.nixlore.dev>
References: <601005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601005/commits/256e3d773b22da48da5c7abf2eaea4afa5f4b581
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlcopyeditor/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/xm/xmlcopyeditor/package.nix b/pkgs/by-name/xm/xmlcopyeditor/package.nix
index 2baaf2ac1837..06f446a6428c 100644
--- a/pkgs/by-name/xm/xmlcopyeditor/package.nix
+++ b/pkgs/by-name/xm/xmlcopyeditor/package.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "initGenericErrorDefaultFunc ( NULL )" "xmlSetGenericErrorFunc( nullptr , nullptr )"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     intltool
     pkg-config
@@ -53,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     xercesc
   ];
 
+  configureFlags = [
+    "--with-wx-config=${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}"
+  ];
+
   env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
 
   enableParallelBuilding = true;
