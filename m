From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.eio_posix: fix x86_64 darwin compatibility
Date: Wed, 03 Apr 2024 12:57:43 +0000
Message-ID: <301235.patch.07a0ecc90d1d@nixpkgs.nixlore.dev>
In-Reply-To: <301235@nixpkgs.nixlore.dev>
References: <301235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301235/commits/07a0ecc90d1d57ee7e784c27f9f89e51fab9521c
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eio/posix.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/eio/posix.nix b/pkgs/development/ocaml-modules/eio/posix.nix
index e8dc4072bab1..636c3fbe12b8 100644
--- a/pkgs/development/ocaml-modules/eio/posix.nix
+++ b/pkgs/development/ocaml-modules/eio/posix.nix
@@ -1,4 +1,6 @@
-{ buildDunePackage
+{ lib
+, stdenv
+, buildDunePackage
 , dune-configurator
 , eio
 , fmt
@@ -24,4 +26,6 @@ buildDunePackage {
     logs
     iomux
   ];
+
+  hardeningDisable = lib.optional stdenv.isDarwin "strictoverflow";
 }
