From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xmlformat: add update script
Date: Sun, 05 Jan 2025 21:36:28 +0000
Message-ID: <371266.patch.0e864793f19e@nixpkgs.nixlore.dev>
In-Reply-To: <371266@nixpkgs.nixlore.dev>
References: <371266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371266/commits/0e864793f19ed1c009d59cbef2fc8e2555612d1b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlformat/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xm/xmlformat/package.nix b/pkgs/by-name/xm/xmlformat/package.nix
index 9e222e510219..52fd2d20623a 100644
--- a/pkgs/by-name/xm/xmlformat/package.nix
+++ b/pkgs/by-name/xm/xmlformat/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   perl,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
@@ -23,6 +24,8 @@ stdenv.mkDerivation {
     cp bin/xmlformat.pl $out/bin/xmlformat
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Configurable formatter (or 'pretty-printer') for XML documents";
     homepage = "https://github.com/someth2say/xmlformat";
