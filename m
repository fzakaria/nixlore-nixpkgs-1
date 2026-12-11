From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] crrcsim: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:36 +0000
Message-ID: <600992.patch.4ce613672377@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992/commits/4ce61367237795b891df23b5fb568ffab66cf040
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crrcsim/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cr/crrcsim/package.nix b/pkgs/by-name/cr/crrcsim/package.nix
index 696078c32c35..19711a0e7be1 100644
--- a/pkgs/by-name/cr/crrcsim/package.nix
+++ b/pkgs/by-name/cr/crrcsim/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "abe59b35ebb4322f3c48e6aca57dbf27074282d4928d66c0caa40d7a97391698";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     libGLU
     libGL
@@ -30,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
   ];
 
+  configureFlags = [
+    "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}"
+  ];
+
   patches = [
     ./gcc6.patch
   ];
