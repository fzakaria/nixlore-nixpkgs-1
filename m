From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] perlPackages.ExtUtilsBuilder: init at 0.011
Date: Thu, 08 Aug 2024 17:11:59 +0000
Message-ID: <333265.patch.fb5d777ed12e@nixpkgs.nixlore.dev>
In-Reply-To: <333265@nixpkgs.nixlore.dev>
References: <333265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333265/commits/fb5d777ed12e15ff15881741a1b72d5b1f94e926
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ca75b93c0083..0231113e6875 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9129,6 +9129,20 @@ with self; {
     };
   };
 
+  ExtUtilsBuilder = buildPerlPackage {
+    pname = "ExtUtils-Builder";
+    version = "0.011";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/L/LE/LEONT/ExtUtils-Builder-0.011.tar.gz";
+      hash = "sha256-65wQUBLjGdqM5tL51+JyrMnaSF6miyL91VfWhTr87IM=";
+    };
+    propagatedBuildInputs = [ ExtUtilsConfig ];
+    meta = {
+      description = "An overview of the foundations of the ExtUtils::Builder Plan framework";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   ExtUtilsCChecker = buildPerlModule {
     pname = "ExtUtils-CChecker";
     version = "0.11";
