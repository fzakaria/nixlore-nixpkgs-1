From: "Nishimara" <me@nishimara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zapret: set NIX_CFLAGS_COMPILE
Date: Thu, 19 Dec 2024 20:35:13 +0000
Message-ID: <366628.patch.a2ca619914db@nixpkgs.nixlore.dev>
In-Reply-To: <366628@nixpkgs.nixlore.dev>
References: <366628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366628/commits/a2ca619914dbfa86b650ac0f58bd774dcda018f1
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
index faa83fd66712..ff8ff729ba5c 100644
--- a/pkgs/by-name/za/zapret/package.nix
+++ b/pkgs/by-name/za/zapret/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "bol-van";
     repo = "zapret";
-    rev = "refs/tags/v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5wylVEE1kqZdUxntRvXdLdnRMoZ1QhmdSJaLm5IVHLU=";
   };
 
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     gawk
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-DZAPRET_GH_VER=${finalAttrs.src.tag} -DZAPRET_GH_HASH=0000000";
+
   makeFlags = [ "TGT=${placeholder "out"}/bin" ];
 
   installPhase = ''
@@ -88,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "DPI bypass multi platform";
     homepage = "https://github.com/bol-van/zapret";
-    changelog = "https://github.com/bol-van/zapret/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/bol-van/zapret/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nishimara ];
     mainProgram = "zapret";
