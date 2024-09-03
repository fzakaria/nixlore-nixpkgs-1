From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] botan: move to finalAttrs
Date: Tue, 03 Sep 2024 10:25:42 +0000
Message-ID: <339226.patch.d62489026da0@nixpkgs.nixlore.dev>
In-Reply-To: <339226@nixpkgs.nixlore.dev>
References: <339226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339226/commits/d62489026da072b7732c47daa711c2e1f27471b7
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/generic.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/botan/generic.nix b/pkgs/development/libraries/botan/generic.nix
index a2acb8183283..47fe74547ebf 100644
--- a/pkgs/development/libraries/botan/generic.nix
+++ b/pkgs/development/libraries/botan/generic.nix
@@ -12,17 +12,17 @@
 , ...
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "botan";
   version = "${baseVersion}.${revision}";
 
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
-    name = "Botan-${version}.${sourceExtension}";
+    name = "Botan-${finalAttrs.version}.${sourceExtension}";
     urls = [
-       "http://files.randombit.net/botan/v${baseVersion}/Botan-${version}.${sourceExtension}"
-       "http://botan.randombit.net/releases/Botan-${version}.${sourceExtension}"
+       "http://files.randombit.net/botan/v${baseVersion}/Botan-${finalAttrs.version}.${sourceExtension}"
+       "http://botan.randombit.net/releases/Botan-${finalAttrs.version}.${sourceExtension}"
     ];
     inherit hash;
   };
@@ -64,4 +64,4 @@ stdenv.mkDerivation rec {
     inherit knownVulnerabilities;
   };
   passthru.updateInfo.downloadPage = "http://files.randombit.net/botan/";
-}
+})
