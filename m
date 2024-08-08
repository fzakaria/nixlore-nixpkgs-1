From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] perlPackages.DistBuild: init at 0.010
Date: Thu, 08 Aug 2024 17:12:03 +0000
Message-ID: <333265.patch.5f70a2a68326@nixpkgs.nixlore.dev>
In-Reply-To: <333265@nixpkgs.nixlore.dev>
References: <333265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333265/commits/5f70a2a68326d26337b1f9b0bb5d412338d8bf94
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ae9769f22baa..783a68a9478b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8040,6 +8040,21 @@ with self; {
     };
   };
 
+  DistBuild = buildPerlModule {
+    pname = "Dist-Build";
+    version = "0.010";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/L/LE/LEONT/Dist-Build-0.010.tar.gz";
+      hash = "sha256-fz9ku/Hb4S2s53Cs8UtS4a0lII/0bdlP+j7/lw3x1fo=";
+    };
+    buildInputs = [ ExtUtilsHasCompiler ];
+    propagatedBuildInputs = [ CPANRequirementsDynamic ExtUtilsBuilder ExtUtilsBuilderCompiler ExtUtilsConfig ExtUtilsHelpers ExtUtilsInstallPaths ];
+    meta = {
+      description = "A modern module builder, author tools not included!";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   DistCheckConflicts = buildPerlPackage {
     pname = "Dist-CheckConflicts";
     version = "0.11";
