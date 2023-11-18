From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/95] perlPackages.TestExpectAndCheck: init at 0.06
Date: Sat, 18 Nov 2023 21:37:30 +0000
Message-ID: <268374.patch.981c0a488cb6@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/981c0a488cb632859f2d01de3f94bfba299b3810
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5c07a93e7f4e..2ec79cf754c4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24971,6 +24971,21 @@ with self; {
     };
   };
 
+  TestExpectAndCheck = buildPerlModule {
+    pname = "Test-ExpectAndCheck";
+    version = "0.06";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/Test-ExpectAndCheck-0.06.tar.gz";
+      hash = "sha256-f/o1XpM8ZqxES7Fy2h0gaq2OmKUGnKMH+MsgFAgvVVY=";
+    };
+    buildInputs = [ Test2Suite ];
+    propagatedBuildInputs = [ Future TestDeep ];
+    meta = {
+      description = "expect/check-style unit testing with object methods";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   TestFailWarnings = buildPerlPackage {
     pname = "Test-FailWarnings";
     version = "0.008";
