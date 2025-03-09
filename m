From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbps: fix build with gcc 14
Date: Sun, 09 Mar 2025 23:17:00 +0000
Message-ID: <388558.patch.6420a2c2d502@nixpkgs.nixlore.dev>
In-Reply-To: <388558@nixpkgs.nixlore.dev>
References: <388558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388558/commits/6420a2c2d5024b2c8cc965c70018334ee5bda6e8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbps/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xb/xbps/package.nix b/pkgs/by-name/xb/xbps/package.nix
index 75668a5b8bb3..052e1338eb6d 100644
--- a/pkgs/by-name/xb/xbps/package.nix
+++ b/pkgs/by-name/xb/xbps/package.nix
@@ -44,6 +44,10 @@ stdenv.mkDerivation rec {
       --replace 'define _BSD_SOURCE' 'define _DEFAULT_SOURCE' \
       --replace '# define _BSD_SOURCE' '#define _DEFAULT_SOURCE'
 
+    # fix calloc argument cause a build failure
+    substituteInPlace bin/xbps-fbulk/main.c \
+      --replace-fail 'calloc(sizeof(*depn), 1)' 'calloc(1UL, sizeof(*depn))'
+
     # fix unprefixed ranlib (needed on cross)
     substituteInPlace lib/Makefile \
       --replace 'SILENT}ranlib ' 'SILENT}$(RANLIB) '
