From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python313Packages.pycurl: 7.45.3-unstable-2024-10-17 -> 7.45.6
Date: Sat, 17 May 2025 22:57:29 +0000
Message-ID: <408185.patch.1eaa01262424@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/1eaa01262424944afe4d3780430cfbd2927c9a6d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pycurl/pycurl/blob/REL_7_45_6/ChangeLog
---
 pkgs/development/python-modules/pycurl/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index 40aa79a8a7e9..7b37d9261877 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "pycurl";
-  version = "7.45.3-unstable-2024-10-17";
+  version = "7.45.6";
   pyproject = true;
 
   disabled = isPyPy; # https://github.com/pycurl/pycurl/issues/208
@@ -23,10 +23,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pycurl";
     repo = "pycurl";
-    # Pinned to newer commit, since the release cadence is not keeping up with curl itself
-    #rev = "refs/tags/REL_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    rev = "885d08b4d3cbc59547b8b80fbd13ab5fc6f27238";
-    hash = "sha256-WnrQhv6xiA+/Uz0hUmQxmEUasxtvlIV2EjlO+ZOUgI8=";
+    tag = "REL_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-M4rO0CaI2SmjdJVS7hWnJZrL72WvayB4aKn707KoNiQ=";
   };
 
   preConfigure = ''
