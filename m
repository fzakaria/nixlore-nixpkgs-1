From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] andi: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:39:38 +0000
Message-ID: <601194.patch.8a7e4d1e014f@nixpkgs.nixlore.dev>
In-Reply-To: <601194@nixpkgs.nixlore.dev>
References: <601194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601194/commits/8a7e4d1e014f55829affb6875b6d719839993db9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/andi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/andi/package.nix b/pkgs/by-name/an/andi/package.nix
index bd93f7411450..84f0ba374593 100644
--- a/pkgs/by-name/an/andi/package.nix
+++ b/pkgs/by-name/an/andi/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-199CjhOdC0BnNyhhTSn/DWmqn/0vSziV+aW2shE1Vuo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -34,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ (lib.enableFeature finalAttrs.finalPackage.doCheck "unit-tests") ];
 
-  nativeCheckInputs = [ glib ];
+  checkInputs = [ glib ];
 
   doCheck = true;
 
