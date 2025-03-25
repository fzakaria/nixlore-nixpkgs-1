From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchnuget: improve "multiple hashes" error message
Date: Tue, 25 Mar 2025 17:05:31 +0000
Message-ID: <393136.patch.5aa2e930ec61@nixpkgs.nixlore.dev>
In-Reply-To: <393136@nixpkgs.nixlore.dev>
References: <393136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393136/commits/5aa2e930ec616bcfcdd5ad89d9d8fc54319e2063
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/fetchnuget/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dotnet/fetchnuget/default.nix b/pkgs/build-support/dotnet/fetchnuget/default.nix
index eca601a746cf..99b70ee4a133 100644
--- a/pkgs/build-support/dotnet/fetchnuget/default.nix
+++ b/pkgs/build-support/dotnet/fetchnuget/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchurl,
   buildDotnetPackage,
   unzip,
@@ -14,10 +15,12 @@ attrs@{
   ...
 }:
 if md5 != "" then
-  throw "fetchnuget does not support md5 anymore, please use 'hash' attribute with SRI hash"
+  throw "fetchnuget does not support md5 anymore, please use 'hash' attribute with SRI hash: ${
+    lib.generators.toPretty { } attrs
+  }"
 # This is also detected in fetchurl, but we just throw here to avoid confusion
 else if (sha256 != "" && hash != "") then
-  throw "multiple hashes passed to fetchNuGet"
+  throw "multiple hashes passed to fetchNuGet: ${lib.generators.toPretty { } url}"
 else
   buildDotnetPackage (
     {
