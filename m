From: "pathetic_lynx" <pathetic_lynx@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] perlPackages.TermReadLinePerl: init at 1.0303
Date: Mon, 05 Feb 2024 18:53:20 +0000
Message-ID: <286549.patch.b7653148ea6e@nixpkgs.nixlore.dev>
In-Reply-To: <286549@nixpkgs.nixlore.dev>
References: <286549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286549/commits/b7653148ea6ea6f2edff55748a034819638a049e
X-GitHub-Login: pathetic-lynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index db285508f500..7f08cf66e7fd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24575,6 +24575,21 @@ with self; {
     };
   };
 
+  TermReadLinePerl = buildPerlPackage {
+    pname = "Term-ReadLine-Perl";
+    version = "1.0303";
+    outputs = [ "out" ];
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/I/IL/ILYAZ/modules/Term-ReadLine-Perl-1.0303.tar.gz";
+      sha256 = "314b9f8df7e89e77eaac200b9bbcbe28e01e0dab2646ada83c5b26584839095d";
+    };
+    meta = {
+      homepage = "https://metacpan.org/dist/Term-ReadLine";
+      description = "Perl interface to various readline packages.";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   TermReadLineGnu = buildPerlPackage {
     pname = "Term-ReadLine-Gnu";
     version = "1.46";
