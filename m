From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mailutils: unpin guile
Date: Sat, 14 Jun 2025 11:53:04 +0000
Message-ID: <416667.patch.93555b4ea661@nixpkgs.nixlore.dev>
In-Reply-To: <416667@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667/commits/93555b4ea6616a3f367796050a231b1839adef53
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mailutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
index efd93e5c824f..b24f8a2ed175 100644
--- a/pkgs/tools/networking/mailutils/default.nix
+++ b/pkgs/tools/networking/mailutils/default.nix
@@ -13,7 +13,7 @@
   gdbm,
   gnutls,
   gss,
-  guile_2_2,
+  guile,
   libmysqlclient,
   mailcap,
   nettools,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ nettools ]
     ++ lib.optionals pythonSupport [ python3 ]
-    ++ lib.optionals guileSupport [ guile_2_2 ];
+    ++ lib.optionals guileSupport [ guile ];
 
   patches = [
     ./fix-build-mb-len-max.patch
