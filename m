From: "pathetic_lynx" <pathetic_lynx@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] perlPackages.LogReport[Optional]: init at 1.33 [1.07]
Date: Mon, 05 Feb 2024 18:53:18 +0000
Message-ID: <286549.patch.159caf332b87@nixpkgs.nixlore.dev>
In-Reply-To: <286549@nixpkgs.nixlore.dev>
References: <286549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286549/commits/159caf332b877feb59f2a60ef493db02ce1aa0bc
X-GitHub-Login: pathetic-lynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 527de10d3e8b..843425702b02 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14756,6 +14756,36 @@ with self; {
     };
   };
 
+  LogReport = buildPerlPackage {
+    pname = "Log-Report";
+    version = "1.33";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Log-Report-1.33.tar.gz";
+      sha256 = "49624da338fd7d57288fa22a47241476fb5ce2f6008181f786c7830fe5af01ff";
+    };
+    propagatedBuildInputs = [ DevelGlobalDestruction LogReportOptional StringPrint ];
+    meta = {
+      homepage = "http://perl.overmeer.net/CPAN/";
+      description = "Report a problem, pluggable handlers and language support";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  LogReportOptional = buildPerlPackage {
+    pname = "Log-Report-Optional";
+    version = "1.07";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Log-Report-Optional-1.07.tar.gz";
+      sha256 = "b2658b53176df5afa5d02789368715c86b98c8d04ecd930252bcd7f832cc6224";
+    };
+    propagatedBuildInputs = [ StringPrint ];
+    meta = {
+      homepage = "http://perl.overmeer.net/CPAN/";
+      description = "Log::Report in the lightest form";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   LongJump = buildPerlPackage {
     pname = "Long-Jump";
     version = "0.000001";
