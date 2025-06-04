From: "Jan T. Sott" <jan-torben.sott@derstandard.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nsis: pass version to scons
Date: Wed, 04 Jun 2025 14:49:11 +0000
Message-ID: <413934.patch.07128f770004@nixpkgs.nixlore.dev>
In-Reply-To: <413934@nixpkgs.nixlore.dev>
References: <413934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413934/commits/07128f7700040bd2e2573f816da0306d870a584e
X-GitHub-Login: idleberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ns/nsis/package.nix b/pkgs/by-name/ns/nsis/package.nix
index 88039df00db6..7d93e463090e 100644
--- a/pkgs/by-name/ns/nsis/package.nix
+++ b/pkgs/by-name/ns/nsis/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
     "SKIPUTILS=all"
     "SKIPMISC=all"
     "NSIS_CONFIG_CONST_DATA=no"
+    "VERSION=${version}"
   ] ++ lib.optional stdenv.hostPlatform.isDarwin "APPEND_LINKFLAGS=-liconv";
 
   preBuild = ''
