From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] darwin.ICU: suppress crashing test
Date: Tue, 23 Jul 2024 01:00:40 +0000
Message-ID: <329289.patch.9652f5f19217@nixpkgs.nixlore.dev>
In-Reply-To: <329289@nixpkgs.nixlore.dev>
References: <329289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329289/commits/9652f5f1921769a1263537c68af11d1595e683dc
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the test’s comments, it can crash and should be suppressed if it does.

https://github.com/apple-oss-distributions/ICU/blob/c9f69cae28475b0a32288a48fe223d07b1be4fd3/icuSources/test/cintltst/cmsgtst.c#L234-L259
---
 .../darwin/apple-source-releases/ICU/default.nix    |  2 ++
 .../ICU/suppress-icu-check-crash.patch              | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/ICU/suppress-icu-check-crash.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix
index ed5e998714af..c2c7e5ba2e31 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix
@@ -11,6 +11,8 @@ let
 in
 
 appleDerivation {
+  patches = [ ./suppress-icu-check-crash.patch ];
+
   nativeBuildInputs = [ python3 ];
 
   depsBuildBuild = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ buildPackages.stdenv.cc ];
diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/suppress-icu-check-crash.patch b/pkgs/os-specific/darwin/apple-source-releases/ICU/suppress-icu-check-crash.patch
new file mode 100644
index 000000000000..f3dfb15c4915
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/suppress-icu-check-crash.patch
@@ -0,0 +1,13 @@
+diff --git a/icuSources/test/cintltst/cmsgtst.c b/icuSources/test/cintltst/cmsgtst.c
+index cb328707..1073e6c1 100644
+--- a/icuSources/test/cintltst/cmsgtst.c
++++ b/icuSources/test/cintltst/cmsgtst.c
+@@ -231,7 +231,7 @@ static void MessageFormatTest( void )
+                         austrdup(result), austrdup(testResultStrings[i]) );
+                 }
+ 
+-#if (U_PLATFORM == U_PF_LINUX) /* add platforms here .. */
++#if (U_PLATFORM == U_PF_LINUX || U_PLATFORM == U_PF_DARWIN) /* add platforms here .. */
+                 log_verbose("Skipping potentially crashing test for mismatched varargs.\n");
+ #else
+                 log_verbose("Note: the next is a platform dependent test. If it crashes, add an exclusion for your platform near %s:%d\n", __FILE__, __LINE__); 
