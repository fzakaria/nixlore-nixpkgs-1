From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] buildPerlPackage: export some things harder
Date: Thu, 20 Feb 2025 03:44:09 +0000
Message-ID: <383547.patch.9f2a89f948f1@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/9f2a89f948f19c473c23d8ec358087a9e51f67d8
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those may be used by the later stages of the build.

Co-authored-by: Tristan Ross <tristan.ross@midstall.com>
---
 pkgs/development/perl-modules/generic/builder.sh | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/perl-modules/generic/builder.sh b/pkgs/development/perl-modules/generic/builder.sh
index c95b5cbb7d54..97d0bbcce7ac 100644
--- a/pkgs/development/perl-modules/generic/builder.sh
+++ b/pkgs/development/perl-modules/generic/builder.sh
@@ -23,7 +23,12 @@ preConfigure() {
     local flagsArray=()
     concatTo flagsArray makeMakerFlags
 
-    perl Makefile.PL AR=$AR FULL_AR=$AR CC=$CC LD=$CC CPPRUN="$CC -E" \
+    # Perl expect these to be exported
+    export CPPRUN="$CC -E"
+    export FULL_AR=$AR
+    # Requires to be $CC since it tries adding "-Wl"
+    export LD=$CC
+    perl Makefile.PL AR="$AR" FULL_AR="$AR" CC="$CC" LD="$CC" CPPRUN="$CPPRUN" \
         PREFIX=$out INSTALLDIRS=site "${flagsArray[@]}" \
         PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\"
 }
