From: "Mathias Sven" <mathiassven2@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Test-Nginx: init at 0.30
Date: Wed, 15 May 2024 12:47:04 +0000
Message-ID: <311938.patch.f7591e7cc666@nixpkgs.nixlore.dev>
In-Reply-To: <311938@nixpkgs.nixlore.dev>
References: <311938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311938/commits/f7591e7cc6667f6944b5a6f27c142d5c9b9d6928
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 603bcc1fe313..320d3db5f148 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25522,6 +25522,21 @@ with self; {
     };
   };
 
+  TestNginx = buildPerlPackage {
+    pname = "Test-Nginx";
+    version = "0.30";
+    src = pkgs.fetchurl {
+      url = "mirror://cpan/authors/id/A/AG/AGENT/Test-Nginx-0.30.tar.gz";
+      hash = "sha256-gJdYU1HsIOLANWByNv54tSeevmJDXh/7kokV0m6xJrI=";
+    };
+    propagatedBuildInputs = [ HTTPMessage IPCRun LWP ListMoreUtils TestBase TestLongString TextDiff URI ];
+    meta = {
+      description =
+        "Data-driven test scaffold for Nginx C module and Nginx/OpenResty-based libraries and applications";
+      license = with lib.licenses; [ bsd3 ];
+    };
+  };
+
   TestNoTabs = buildPerlPackage {
     pname = "Test-NoTabs";
     version = "2.02";
