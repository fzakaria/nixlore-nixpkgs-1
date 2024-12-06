From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] woof-doom: add nix-update-script
Date: Fri, 06 Dec 2024 13:28:31 +0000
Message-ID: <362407.patch.fe99acdd31e2@nixpkgs.nixlore.dev>
In-Reply-To: <362407@nixpkgs.nixlore.dev>
References: <362407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362407/commits/fe99acdd31e2bd908f4eb369f1b2776dd247743a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woof-doom/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wo/woof-doom/package.nix b/pkgs/by-name/wo/woof-doom/package.nix
index 0e09f0506c5b..8148761ab965 100644
--- a/pkgs/by-name/wo/woof-doom/package.nix
+++ b/pkgs/by-name/wo/woof-doom/package.nix
@@ -12,6 +12,7 @@
   libxmp,
   libebur128,
   python3,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     openal
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Woof! is a continuation of the Boom/MBF bloodline of Doom source ports";
     homepage = "https://github.com/fabiangreffrath/woof";
