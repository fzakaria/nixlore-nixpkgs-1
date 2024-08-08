From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] perlPackages.ExtUtilsBuilderCompiler: init at 0.019
Date: Thu, 08 Aug 2024 17:12:00 +0000
Message-ID: <333265.patch.9437b42c05af@nixpkgs.nixlore.dev>
In-Reply-To: <333265@nixpkgs.nixlore.dev>
References: <333265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333265/commits/9437b42c05af09d2ee237086eba96a1c2795bc08
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0231113e6875..406cc01c275b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9143,6 +9143,20 @@ with self; {
     };
   };
 
+  ExtUtilsBuilderCompiler = buildPerlPackage {
+    pname = "ExtUtils-Builder-Compiler";
+    version = "0.019";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/L/LE/LEONT/ExtUtils-Builder-Compiler-0.019.tar.gz";
+      hash = "sha256-BFqJXAyZ+awShkHyLmTH0rPeeZWcJZOYWZMTx1uK5E4=";
+    };
+    propagatedBuildInputs = [ ExtUtilsBuilder ExtUtilsConfig ExtUtilsHelpers ];
+    meta = {
+      description = "An interface around different compilers";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   ExtUtilsCChecker = buildPerlModule {
     pname = "ExtUtils-CChecker";
     version = "0.11";
