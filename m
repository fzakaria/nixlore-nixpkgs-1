From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/42] gittyup: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:37 +0000
Message-ID: <579597.patch.1a2acafc42a7@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/1a2acafc42a7edd78a4ca5d95867dd0f560b1791
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091937.N2PnkivyNs_eiA4RmiP3Ryl9s8cbmHYPRcewBvJpNm4@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/gi/gittyup/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/gittyup/package.nix b/pkgs/by-name/gi/gittyup/package.nix
index b29a30e40e2f..7fdaf3098453 100644
--- a/pkgs/by-name/gi/gittyup/package.nix
+++ b/pkgs/by-name/gi/gittyup/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
       (cmakeBool "USE_SYSTEM_LUA" true)
       (cmakeBool "USE_SYSTEM_OPENSSL" true)
       (cmakeBool "ENABLE_UPDATE_OVER_GUI" false)
+      (cmakeBool "GENERATE_APPDATA" true)
     ];
 
   nativeBuildInputs = [
@@ -65,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # Those are not program libs, just some Qt5 libs that the build system leaks for some reason
     rm -rf $out/{include,lib}
+    mv $out/share/metainfo/{gittyup.appdata.xml,com.github.Murmele.Gittyup.metainfo.xml}
   '';
 
   meta = {
