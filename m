From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] n8n: speed up fixup phase
Date: Fri, 13 Dec 2024 15:19:10 +0000
Message-ID: <364947.patch.d2b3fd14719d@nixpkgs.nixlore.dev>
In-Reply-To: <364947@nixpkgs.nixlore.dev>
References: <364947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364947/commits/d2b3fd14719d9dd3f043740263321046ac4e1951
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 824c99e6f8f8..90b969fd484a 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -88,7 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = ./update.sh;
   };
 
+  # this package has ~80000 files, these take too long and seem to be unnecessary
   dontStrip = true;
+  dontPatchELF = true;
+  dontRewriteSymlinks = true;
 
   meta = {
     description = "Free and source-available fair-code licensed workflow automation tool";
