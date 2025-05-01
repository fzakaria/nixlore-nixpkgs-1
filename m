From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: fix build
Date: Thu, 01 May 2025 17:41:31 +0000
Message-ID: <403369.patch.a2e18fa892cf@nixpkgs.nixlore.dev>
In-Reply-To: <403369@nixpkgs.nixlore.dev>
References: <403369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403369/commits/a2e18fa892cf1bdc30ddae2575010a69ead0b3aa
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

27b5da7290de9a23ce904183ae131884770863f1 updated libavif and added
patches and enabled tests. This reverts both those changes to make the
overridden version build again.
---
 pkgs/by-name/an/ansel/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 8e7d7dc50645..d6abffa3745e 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -71,9 +71,12 @@ let
     src = fetchFromGitHub {
       owner = "AOMediaCodec";
       repo = "libavif";
-      rev = "v${version}";
+      tag = "v${version}";
       hash = "sha256-mUi0DU99XV3FzUZ8/9uJZU+W3fc6Bk6+y6Z78IRZ9Qs=";
     };
+
+    patches = [ ];
+    doCheck = false;
   };
 in
 stdenv.mkDerivation {
