From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ax25-apps: 0.0.8-rc5 -> 0.0.8-rc5-unstable-2021-05-13
Date: Wed, 12 Mar 2025 02:05:11 +0000
Message-ID: <389138.patch.fd27de630d30@nixpkgs.nixlore.dev>
In-Reply-To: <389138@nixpkgs.nixlore.dev>
References: <389138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389138/commits/fd27de630d302c95f4914587520246a21f4aac6d
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add autoreconf to buildInputs.

Point to radiocatalog mirror on github since
https://linux-ax25.in-berlin.de is regularly returning a 500.
---
 pkgs/by-name/ax/ax25-apps/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ax/ax25-apps/package.nix b/pkgs/by-name/ax/ax25-apps/package.nix
index 3ec0698d81fc..8a8e281b905d 100644
--- a/pkgs/by-name/ax/ax25-apps/package.nix
+++ b/pkgs/by-name/ax/ax25-apps/package.nix
@@ -1,25 +1,29 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   libax25,
   ncurses,
 }:
 
 stdenv.mkDerivation rec {
   pname = "ax25-apps";
-  version = "0.0.8-rc5";
+  version = "0.0.8-rc5-unstable-2021-05-13";
 
   buildInputs = [
+    autoreconfHook
     libax25
     ncurses
   ];
 
-  # Due to recent unsolvable administrative domain problems with linux-ax25.org,
-  # the new domain is linux-ax25.in-berlin.de
-  src = fetchurl {
-    url = "https://linux-ax25.in-berlin.de/pub/ax25-apps/ax25-apps-${version}.tar.gz";
-    sha256 = "sha256-MzQOIyy5tbJKmojMrgtOcsaQTFJvs3rqt2hUgholz5Y=";
+  # src from linux-ax25.in-berlin.de remote has been
+  # unreliable, pointing to github mirror from the radiocatalog
+  src = fetchFromGitHub {
+    owner = "radiocatalog";
+    repo = "ax25-apps";
+    rev = "afc4a5faa01a24c4da1d152b901066405f36adb6";
+    hash = "sha256-RLeFndis2OhIkJPLD+YfEUrJdZL33huVzlHq+kGq7dA=";
   };
 
   configureFlags = [
