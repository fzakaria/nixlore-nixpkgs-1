From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ndpi: 4.12 -> 4.10
Date: Tue, 11 Feb 2025 16:13:29 +0000
Message-ID: <381214.patch.f3b435416cb8@nixpkgs.nixlore.dev>
In-Reply-To: <381214@nixpkgs.nixlore.dev>
References: <381214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381214/commits/f3b435416cb8ff45c20ea9f5e52831f4271637cf
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrade ndpi to fix building ntopng, which is the only user of this
library. (Note that ndpi 4.11 doesn't exist.)

Fixes: 63c1ea97a19f189387cc0056ef24b4c4e76a8002 ("ndpi: 4.10 -> 4.12")
(A plain revert fails because of treewide changes.)

Ref. https://github.com/NixOS/nixpkgs/issues/380866
---
 pkgs/by-name/nd/ndpi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nd/ndpi/package.nix b/pkgs/by-name/nd/ndpi/package.nix
index 134487ef4e96..ffade02b5b4a 100644
--- a/pkgs/by-name/nd/ndpi/package.nix
+++ b/pkgs/by-name/nd/ndpi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ndpi";
-  version = "4.12";
+  version = "4.10";
 
   src = fetchFromGitHub {
     owner = "ntop";
     repo = "nDPI";
     tag = finalAttrs.version;
-    hash = "sha256-jdyKvM/Tb9pRWQPxpB/UQOOKamWrTS24Ofc3M5M1Zso=";
+    hash = "sha256-iXqvDMJsOXcg9YkqKFgInLLfH6j/HEp4bEaIl6dpVtc=";
   };
 
   nativeBuildInputs = [
