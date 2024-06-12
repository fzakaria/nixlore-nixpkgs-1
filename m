From: "Chris McDonough" <chrism@plope.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] chmod server dir and be more explicit
Date: Wed, 12 Jun 2024 06:56:38 +0000
Message-ID: <319249.patch.c561517d145a@nixpkgs.nixlore.dev>
In-Reply-To: <319249@nixpkgs.nixlore.dev>
References: <319249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319249/commits/c561517d145a6cfd99ef63b92e75f456ae71cea2
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdio-scanner/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rd/rdio-scanner/package.nix b/pkgs/by-name/rd/rdio-scanner/package.nix
index eacae0a075b9..33ab457c7f4d 100644
--- a/pkgs/by-name/rd/rdio-scanner/package.nix
+++ b/pkgs/by-name/rd/rdio-scanner/package.nix
@@ -30,7 +30,8 @@ buildGoModule {
   sourceRoot = "${src.name}/server";
   vendorHash = "sha256-Dvb8g+XtMcI9bbB83AZ94UI54L10jmBnXYrgzGe9200=";
   postUnpack = ''
-    cp -r ${rdio-scanner-client}/webapp .
+    chmod ugo+w /build/source/server
+    cp -r ${rdio-scanner-client}/webapp /build/source/server
   '';
   postInstall = ''
     mv $out/bin/server $out/bin/rdio-scanner
