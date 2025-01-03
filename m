From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openconnect: 9.12 -> 9.12-unstable-2025-01-14
Date: Fri, 03 Jan 2025 10:56:05 +0000
Message-ID: <370555.patch.a5ea75e611fb@nixpkgs.nixlore.dev>
In-Reply-To: <370555@nixpkgs.nixlore.dev>
References: <370555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370555/commits/a5ea75e611fb5bf6898d7d72401f6cb2aacf30f0
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
index d81fe2ef67b2..0e465f4f109f 100644
--- a/pkgs/tools/networking/openconnect/default.nix
+++ b/pkgs/tools/networking/openconnect/default.nix
@@ -1,16 +1,18 @@
 {
   callPackage,
-  fetchurl,
+  fetchFromGitLab,
 }:
 let
   common = opts: callPackage (import ./common.nix opts) { };
 in
 rec {
-  openconnect = common rec {
-    version = "9.12";
-    src = fetchurl {
-      url = "ftp://ftp.infradead.org/pub/openconnect/openconnect-${version}.tar.gz";
-      sha256 = "sha256-or7c46pN/nXjbkB+SOjovJHUbe9TNayVZPv5G9SyQT4=";
+  openconnect = common {
+    version = "9.12-unstable-2025-01-14";
+    src = fetchFromGitLab {
+      owner = "openconnect";
+      repo = "openconnect";
+      rev = "f17fe20d337b400b476a73326de642a9f63b59c8";
+      hash = "sha256-OBEojqOf7cmGtDa9ToPaJUHrmBhq19/CyZ5agbP7WUw=";
     };
   };
 
