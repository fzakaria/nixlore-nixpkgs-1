From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] meson: remove OpenLDAP dependency
Date: Fri, 07 Mar 2025 20:18:27 +0000
Message-ID: <388016.patch.9fde026a6010@nixpkgs.nixlore.dev>
In-Reply-To: <388016@nixpkgs.nixlore.dev>
References: <388016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388016/commits/9fde026a60100abfabb6522b457682e9541d44ac
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer necessary now that the SDK retains the Apple OpenLDAP
fork headers.
---
 pkgs/by-name/me/meson/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 581f844c8b6c..dcf1fa020c2f 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -8,7 +8,6 @@
   libblocksruntime,
   llvmPackages,
   libxcrypt,
-  openldap,
   ninja,
   pkg-config,
   python3,
@@ -104,7 +103,6 @@ python3.pkgs.buildPythonApplication rec {
       LDAP
       OpenAL
       OpenGL
-      openldap
     ]
     ++ lib.optionals (stdenv.cc.isClang && !stdenv.hostPlatform.isDarwin) [
       # https://github.com/mesonbuild/meson/blob/bd3f1b2e0e70ef16dfa4f441686003212440a09b/test%20cases/common/184%20openmp/meson.build
