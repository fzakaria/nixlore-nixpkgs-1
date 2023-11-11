From: "tu-maurice" <valentin.gehrke@zom.bi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl538Packages.WWWCurl: fix build
Date: Sat, 11 Nov 2023 22:56:11 +0000
Message-ID: <266924.patch.dfb410736b1e@nixpkgs.nixlore.dev>
In-Reply-To: <266924@nixpkgs.nixlore.dev>
References: <266924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266924/commits/dfb410736b1e793755d66036a3274a025139ea6f
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7a0db7fa2165..2bbd04c82b41 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -27790,6 +27790,14 @@ with self; {
         hash = "sha256-2lHV8qKZPdM/WnuvNYphCGRAq7UOTdPKH0k56iYtPMI=";
         name = "WWWCurl-curl-7.71.0.patch";
       })
+      (fetchpatch {
+        url = "https://raw.githubusercontent.com/macports/macports-ports/62fb4c05790ca7f1f0cd68da9801bca6f1f91206/perl/p5-www-curl/files/constants-ignore-macros.patch";
+        hash = "sha256-zlW3roDVZ+JWEatwrvvXxtYxkCD3p89rQ+5iuqSI/gA=";
+        name = "WWWCurl-constants-ignore-macros.patch";
+
+        # Fix file path in patch
+        decode = "sed -e 's#Makefile.PL.orig#a/Makefile.PL#'";
+      })
     ];
     env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-return-type";
     buildInputs = [ pkgs.curl ];
