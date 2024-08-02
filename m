From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] bonnmotion: remove hardcoded /build
Date: Fri, 02 Aug 2024 21:19:20 +0000
Message-ID: <331855.patch.afc35531ae9f@nixpkgs.nixlore.dev>
In-Reply-To: <331855@nixpkgs.nixlore.dev>
References: <331855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331855/commits/afc35531ae9f2f5bbf9ea4064999f99021360b8b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/bonnmotion/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/bonnmotion/default.nix b/pkgs/development/tools/misc/bonnmotion/default.nix
index 0c3406c785eb..dc77da6d7e18 100644
--- a/pkgs/development/tools/misc/bonnmotion/default.nix
+++ b/pkgs/development/tools/misc/bonnmotion/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     cp ./bin/bm $out/bin/
 
     substituteInPlace $out/bin/bm \
-      --replace /build/source $out/share/bonnmotion
+      --replace-fail "$PWD" $out/share/bonnmotion
 
     runHook postInstall
   '';
