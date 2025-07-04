From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] {lttng-tools,lttng-ust}: {2.13.15,2.13.9} -> 2.14.0
Date: Fri, 04 Jul 2025 14:10:09 +0000
Message-ID: <422427.patch.bd5b2098a737@nixpkgs.nixlore.dev>
In-Reply-To: <422427@nixpkgs.nixlore.dev>
References: <422427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422427/commits/bd5b2098a737c55a329ca5828a565e7bbdba78fd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages have so tight version dependencies that they must be
upgraded together (or else git bisect breaks).

https://github.com/lttng/lttng-tools/releases/tag/v2.14.0
https://github.com/lttng/lttng-ust/releases/tag/v2.14.0

Fixes: https://github.com/NixOS/nixpkgs/issues/420795 ("Build failure: lttng-tools")
---
 pkgs/by-name/lt/lttng-tools/package.nix | 6 ++++--
 pkgs/by-name/lt/lttng-ust/package.nix   | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lt/lttng-tools/package.nix b/pkgs/by-name/lt/lttng-tools/package.nix
index 445f47be4e96..7acdae15a541 100644
--- a/pkgs/by-name/lt/lttng-tools/package.nix
+++ b/pkgs/by-name/lt/lttng-tools/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  babeltrace2,
   popt,
   libuuid,
   liburcu,
@@ -13,15 +14,16 @@
 
 stdenv.mkDerivation rec {
   pname = "lttng-tools";
-  version = "2.13.15";
+  version = "2.14.0";
 
   src = fetchurl {
     url = "https://lttng.org/files/lttng-tools/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-lupCNR7hEsGdrZ/ceq6TtYPZ8XIrIXVmSjgdLTN3A8Q=";
+    sha256 = "sha256-2MOcJs7BO3vYJVHNUqIu/DWLiI4268+cG2DvHDo8L9M=";
   };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
+    babeltrace2
     popt
     libuuid
     liburcu
diff --git a/pkgs/by-name/lt/lttng-ust/package.nix b/pkgs/by-name/lt/lttng-ust/package.nix
index b2f4b71e4535..0455146aaed8 100644
--- a/pkgs/by-name/lt/lttng-ust/package.nix
+++ b/pkgs/by-name/lt/lttng-ust/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lttng-ust";
-  version = "2.13.9";
+  version = "2.14.0";
 
   src = fetchFromGitHub {
     owner = "lttng";
     repo = "lttng-ust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iwMhXUH569ey16C8F4HzU1ebZbn1oyDWOGpSIIokuGA=";
+    hash = "sha256-9WZDjOGfflEc6BUUO3W70KeLcZnTaePkF8eg8Ns/lQc=";
   };
 
   outputs = [
