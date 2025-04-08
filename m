From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.DataEntropy: 0.007 -> 0.008
Date: Tue, 08 Apr 2025 08:29:34 +0000
Message-ID: <397038.patch.7f33e3d0839b@nixpkgs.nixlore.dev>
In-Reply-To: <397038@nixpkgs.nixlore.dev>
References: <397038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397038/commits/7f33e3d0839b4dd86fec539ca00dd9f0b5dfb1cd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-1860.

https://metacpan.org/release/RRWO/Data-Entropy-0.008/source/Changes
(cherry picked from commit 9af9832b588f8fc5c323670c8e0abe765454cea0)
---
 pkgs/top-level/perl-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1bdecf5734f1..7b4fe9b1129c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8067,15 +8067,16 @@ with self;
     };
   };
 
-  DataEntropy = buildPerlModule {
+  DataEntropy = buildPerlPackage {
     pname = "Data-Entropy";
-    version = "0.007";
+    version = "0.008";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Z/ZE/ZEFRAM/Data-Entropy-0.007.tar.gz";
-      hash = "sha256-JhHEoaMDhZTXnqTtFNnhWpr493EF9RZneV/k+KU0J+Q=";
+      url = "mirror://cpan/authors/id/R/RR/RRWO/Data-Entropy-0.008.tar.gz";
+      hash = "sha256-GKUrE4boLGuM2zhKOYYdYCIKRCp5DgdwEL5y3YU7Z7M=";
     };
     propagatedBuildInputs = [
       CryptRijndael
+      CryptURandom
       DataFloat
       HTTPLite
       ParamsClassify
