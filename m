From: "Dev380" <49997896+Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nitter: make about page's version string match upstream
Date: Sat, 28 Jun 2025 23:19:14 +0000
Message-ID: <420879.patch.4e8a89720dd0@nixpkgs.nixlore.dev>
In-Reply-To: <420879@nixpkgs.nixlore.dev>
References: <420879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420879/commits/4e8a89720dd048938075a89c16c548e7a2bcbbc4
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The /about page in upstream uses the format "YYYY.MM.DD-<short commit
hash>"
in the footer. However, the nix package currently uses the nix version
string
for reproducibility. This causes issues with the [nitter instance status
page](https://status.d420.de)
not being able to detect the version of any instance running with nix,
so
this commit tries to make it match what the impure upstream version
would do.
---
 pkgs/by-name/ni/nitter/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index b5ca7d99096e..b6cf0909a1d5 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -8,9 +8,13 @@
 }:
 
 buildNimPackage (
-  finalAttrs: prevAttrs: {
+  finalAttrs: prevAttrs:
+  let
+    date = "2025-05-01";
+  in
+  {
     pname = "nitter";
-    version = "0-unstable-2025-05-01";
+    version = "0-unstable-${date}";
 
     src = fetchFromGitHub {
       owner = "zedeus";
@@ -23,8 +27,8 @@ buildNimPackage (
 
     patches = [
       (replaceVars ./nitter-version.patch {
-        inherit (finalAttrs) version;
-        inherit (finalAttrs.src) rev;
+        version = lib.replaceString "-" "." date;
+        rev = builtins.substring 0 7 finalAttrs.src.rev;
         url = builtins.replaceStrings [ "archive" ".tar.gz" ] [ "commit" "" ] finalAttrs.src.url;
       })
     ];
