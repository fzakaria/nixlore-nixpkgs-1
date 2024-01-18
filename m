From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkeybd: add HTTPS source URL
Date: Thu, 18 Jan 2024 06:31:39 +0000
Message-ID: <281697.patch.1c76a0d0f3e3@nixpkgs.nixlore.dev>
In-Reply-To: <281697@nixpkgs.nixlore.dev>
References: <281697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281697/commits/1c76a0d0f3e353ac5fcb23d65ace9c84f5762ffc
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vkeybd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/vkeybd/default.nix b/pkgs/applications/audio/vkeybd/default.nix
index 642a75f71f2f..1f8f6e1b0183 100644
--- a/pkgs/applications/audio/vkeybd/default.nix
+++ b/pkgs/applications/audio/vkeybd/default.nix
@@ -5,7 +5,10 @@ stdenv.mkDerivation  rec {
   version = "0.1.18d";
 
   src = fetchurl {
-    url = "ftp://ftp.suse.com/pub/people/tiwai/vkeybd/${pname}-${version}.tar.bz2";
+    urls = [
+      "ftp://ftp.suse.com/pub/people/tiwai/vkeybd/${pname}-${version}.tar.bz2"
+      "https://mirrors.lug.mtu.edu/gentoo/distfiles/e6/${pname}-${version}.tar.bz2"
+    ];
     sha256 = "0107b5j1gf7dwp7qb4w2snj4bqiyps53d66qzl2rwj4jfpakws5a";
   };
 
