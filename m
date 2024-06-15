From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bftpd: fix darwin build
Date: Sat, 15 Jun 2024 23:05:10 +0000
Message-ID: <320153.patch.e293ea39d0f4@nixpkgs.nixlore.dev>
In-Reply-To: <320153@nixpkgs.nixlore.dev>
References: <320153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320153/commits/e293ea39d0f4ddff589f52d2c9382bec78bfccfa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly set the C standard to fix builds on new compilers.

(cherry picked from commit c3a453e548a0cd8ce3f5481f53774bd7abd15021)
---
 pkgs/servers/ftp/bftpd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/ftp/bftpd/default.nix b/pkgs/servers/ftp/bftpd/default.nix
index a46a2503e802..443fe5ced557 100644
--- a/pkgs/servers/ftp/bftpd/default.nix
+++ b/pkgs/servers/ftp/bftpd/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libxcrypt ];
 
+  CFLAGS = "-std=gnu89";
+
   preConfigure = ''
     sed -re 's/-[og] 0//g' -i Makefile*
   '';
