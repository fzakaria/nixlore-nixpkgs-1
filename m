From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] xboard: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:41 +0000
Message-ID: <600992.patch.4b2089c05a07@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992/commits/4b2089c05a077559c699ecb22b8537c65e813f2e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xboard/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index c82e89b8686f..6954b6a331d8 100644
--- a/pkgs/by-name/xb/xboard/package.nix
+++ b/pkgs/by-name/xb/xboard/package.nix
@@ -32,10 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-P21e6ikimEvm0k98RCeEuvC/ZVtWbosXzioOB18tUbI=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
     perl
+    texinfo
   ];
   buildInputs = [
     libx11
@@ -47,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxmu
     libxext
     gnuchess
-    texinfo
     libxpm
     librsvg
     cairo
