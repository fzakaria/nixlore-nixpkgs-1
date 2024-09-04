From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] botan: only build the requested parts
Date: Wed, 04 Sep 2024 14:49:11 +0000
Message-ID: <339560.patch.4c465c0155ed@nixpkgs.nixlore.dev>
In-Reply-To: <339560@nixpkgs.nixlore.dev>
References: <339560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339560/commits/4c465c0155ed9c4403886ea640ff7255587351c3
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index 907d9de86764..8be711df6a27 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -50,10 +50,17 @@ let
           ]
         );
 
+      buildTargets =
+        [ "cli" ]
+        ++ lib.optionals finalAttrs.doCheck [ "tests" ]
+        ++ lib.optionals static [ "static" ]
+        ++ lib.optionals (!static) [ "shared" ];
+
       botanConfigureFlags =
         [
           "--prefix=${placeholder "out"}"
           "--no-install-python-module"
+          "--build-targets=${lib.concatStringsSep "," finalAttrs.buildTargets}"
           "--with-bzip2"
           "--with-zlib"
         ]
@@ -62,10 +69,6 @@ let
         ]
         ++ lib.optionals stdenv.hostPlatform.isAarch64 [
           "--cpu=aarch64"
-        ]
-        ++ lib.optionals static [
-          "--enable-static-library"
-          "--disable-shared-library"
         ];
 
       configurePhase = ''
