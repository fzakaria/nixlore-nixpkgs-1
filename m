From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] voms: 2.1.0-rc2-unstable-2022-06-14 -> 2.1.0-rc3
Date: Mon, 27 Nov 2023 10:57:31 +0000
Message-ID: <270400.patch.b8463bf79b97@nixpkgs.nixlore.dev>
In-Reply-To: <270400@nixpkgs.nixlore.dev>
References: <270400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270400/commits/b8463bf79b97983477b1a8d4590dd36f6040bd3b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/voms/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/voms/default.nix b/pkgs/tools/networking/voms/default.nix
index 8157625943f6..c0fc9279a490 100644
--- a/pkgs/tools/networking/voms/default.nix
+++ b/pkgs/tools/networking/voms/default.nix
@@ -18,15 +18,15 @@
 , externalEtc ? "/etc"
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "voms";
-  version = "2.1.0-rc2-unstable-2022-06-14";
+  version = "2.1.0-rc3";
 
   src = fetchFromGitHub {
     owner = "italiangrid";
     repo = "voms";
-    rev = "8e99bb96baaf197f0f557836e2829084bb1bb00e"; # develop branch
-    hash = "sha256-FG4fHO2lsQ3t/ZaKT9xY+xqdQHfdtzi5ULtxLhdPnss=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-QTYLLiR3VdTV7NWNv9juTcxPSR7D9sE5BwWARVCzr7s=";
   };
 
   passthru = {
@@ -83,4 +83,4 @@ stdenv.mkDerivation {
     platforms = platforms.linux; # gsoap is currently Linux-only in Nixpkgs
     maintainers = with maintainers; [ ShamrockLee ];
   };
-}
+})
