From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsdgames: fix build
Date: Thu, 02 Jan 2025 18:39:15 +0000
Message-ID: <370331.patch.4301793357ab@nixpkgs.nixlore.dev>
In-Reply-To: <370331@nixpkgs.nixlore.dev>
References: <370331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370331/commits/4301793357ab4a286f76e7136a40d9312da2241a
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsdgames/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bs/bsdgames/package.nix b/pkgs/by-name/bs/bsdgames/package.nix
index a134b4c8c291..4a57c259570d 100644
--- a/pkgs/by-name/bs/bsdgames/package.nix
+++ b/pkgs/by-name/bs/bsdgames/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation rec {
     EOF
 
     sed -e s/getline/bsdgames_local_getline/g -i $(grep getline -rl .)
+    sed -e '/sigpause/d' -i hunt/hunt/otto.c
   '';
 
   postConfigure = ''
