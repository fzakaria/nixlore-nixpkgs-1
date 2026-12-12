From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] pong3d: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:13:44 +0000
Message-ID: <601254.patch.3e1e2a8467b7@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254/commits/3e1e2a8467b78c6acc2cb51330a699e3e71966dc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pong3d/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pong3d/package.nix b/pkgs/by-name/po/pong3d/package.nix
index d9aebcadbd02..e7bf29e055be 100644
--- a/pkgs/by-name/po/pong3d/package.nix
+++ b/pkgs/by-name/po/pong3d/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
 
+  bashNonInteractive,
   libx11,
 }:
 
@@ -32,7 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
        #include <string.h>"
   '';
 
-  buildInputs = [ libx11 ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the 3dpong-*.sh scripts
+    libx11
+  ];
 
   makeFlags = [
     "PREFIX=$(out)"
