From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] perlPackages.CPANRequirementsDynamic: init at 0.001
Date: Thu, 08 Aug 2024 17:12:04 +0000
Message-ID: <333265.patch.84e69d20a847@nixpkgs.nixlore.dev>
In-Reply-To: <333265@nixpkgs.nixlore.dev>
References: <333265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333265/commits/84e69d20a8471143e983f438bbf1a9a8fbde4203
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 783a68a9478b..ec4c0aea0dc8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4924,6 +4924,22 @@ with self; {
     };
   };
 
+  CPANRequirementsDynamic = buildPerlPackage {
+    pname = "CPAN-Requirements-Dynamic";
+    version = "0.001";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/L/LE/LEONT/CPAN-Requirements-Dynamic-0.001.tar.gz";
+      hash = "sha256-S1kOcSuaymgMNjGFXuFqULhPoCJ8Ni4TsjenWgFInvU=";
+    };
+    propagatedBuildInputs = [ ExtUtilsConfig ExtUtilsHasCompiler
+                              CPANMetaRequirements # needs never than in core
+                            ];
+    meta = {
+      description = "Dynamic prerequisites in meta files";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   CPANUploader = buildPerlPackage {
     pname = "CPAN-Uploader";
     version = "0.103018";
