From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/95] perlPackages.TimeOut: cleanups
Date: Sat, 18 Nov 2023 21:37:28 +0000
Message-ID: <268374.patch.6d0639ad9868@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/6d0639ad98684f01ee2bd400ec982dfa2feb9859
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5d699d0d47c2..1c872b0d5209 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -27408,6 +27408,8 @@ with self; {
       url = "mirror://cpan/authors/id/P/PA/PATL/Time-Out-0.11.tar.gz";
       hash = "sha256-k5baaY/UUtnOYNZCzaIQjxHyDtdsiWF3muEbiXroFdI=";
     };
+    buildInputs = [ ExtUtilsMakeMakerCPANfile TestFatal TestNeeds ];
+    propagatedBuildInputs = [ TryTiny ];
     meta = {
       description = "Easily timeout long running operations";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
