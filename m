From: "pathetic_lynx" <pathetic_lynx@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] perlPackages.DBDODBC: init at 1.61
Date: Mon, 05 Feb 2024 18:53:15 +0000
Message-ID: <286549.patch.8dfe23b993c8@nixpkgs.nixlore.dev>
In-Reply-To: <286549@nixpkgs.nixlore.dev>
References: <286549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286549/commits/8dfe23b993c82ad419741f0622af5facc5ae3b01
X-GitHub-Login: pathetic-lynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5294bca52c80..45bbcc66703f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7233,6 +7233,22 @@ with self; {
     };
   };
 
+  DBDODBC = buildPerlPackage {
+    pname = "DBD-ODBC";
+    version = "1.61";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MJ/MJEVANS/DBD-ODBC-1.61.tar.gz";
+      sha256 = "96def438c9610d72d0e24d007ea0eacd0059b5203c17eadb623bdea22fa9f40a";
+    };
+    buildInputs = [ pkgs.unixODBC ];
+    propagatedBuildInputs = [ DBI ];
+    meta = {
+      homepage = "http://search.cpan.org/dist/DBD-ODBC/";
+      description = "ODBC DBD for Perl DBI";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   DBDOracle = buildPerlPackage {
     pname = "DBD-Oracle";
     version = "1.83";
