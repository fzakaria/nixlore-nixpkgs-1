From: "pathetic_lynx" <pathetic_lynx@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] perlPackages.StringPrint: init at 0.94
Date: Mon, 05 Feb 2024 18:53:19 +0000
Message-ID: <286549.patch.6411517c9bcb@nixpkgs.nixlore.dev>
In-Reply-To: <286549@nixpkgs.nixlore.dev>
References: <286549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286549/commits/6411517c9bcb829bd8624b08925da55322248b59
X-GitHub-Login: pathetic-lynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 843425702b02..db285508f500 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23544,6 +23544,21 @@ with self; {
     };
   };
 
+  StringPrint = buildPerlPackage {
+    pname = "String-Print";
+    version = "0.94";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/String-Print-0.94.tar.gz";
+      sha256 = "9b3cd677adb7a40cb183bd6c60db80d96adcabd5aae27e324e3ee37e3275229b";
+    };
+    propagatedBuildInputs = [ HTMLParser TimeDate UnicodeLineBreak ];
+    meta = {
+      homepage = "http://perl.overmeer.net/CPAN/";
+      description = "Printf extensions";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   StringRandom = buildPerlModule {
     pname = "String-Random";
     version = "0.32";
