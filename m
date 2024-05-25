From: "Daniel Mita" <966706+m-dango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add Devel::Cover perl module
Date: Sat, 25 May 2024 13:56:24 +0000
Message-ID: <314600.patch.f7c8c1d26dfd@nixpkgs.nixlore.dev>
In-Reply-To: <314600@nixpkgs.nixlore.dev>
References: <314600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314600/commits/f7c8c1d26dfdfd37e2316b7b01fa5403298b8115
X-GitHub-Login: m-dango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index fcf4837d4429..2ce14358c3b4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6949,6 +6949,21 @@ with self; {
     };
   };
 
+  DevelCover = buildPerlPackage {
+    pname = "Devel-Cover";
+    version = "1.42";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PJ/PJCJ/Devel-Cover-1.42.tar.gz";
+      hash = "";
+    };
+    meta = {
+      description = "Code coverage metrics for Perl";
+      homepage = "https://metacpan.org/pod/Devel::Cover";
+      license = with lib.licenses; [ artistic2 ];
+      maintainers = with maintainers; [ m-dango ];
+    };
+  };
+
   DevelDeprecationsEnvironmental = buildPerlPackage {
     pname = "Devel-Deprecations-Environmental";
     version = "1.101";
