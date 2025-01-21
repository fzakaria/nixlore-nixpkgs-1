From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-geoip.generator: 202501160051 -> 202501190004
Date: Tue, 21 Jan 2025 05:42:24 +0000
Message-ID: <375434.patch.b97d6cca5260@nixpkgs.nixlore.dev>
In-Reply-To: <375434@nixpkgs.nixlore.dev>
References: <375434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375434/commits/b97d6cca52609e8aaa4aaec88a273ec1c3b055f9
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-geoip/package.nix | 26 ++++++-------------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-geoip/package.nix b/pkgs/by-name/v2/v2ray-geoip/package.nix
index 249fe0e26581..e7546a695694 100644
--- a/pkgs/by-name/v2/v2ray-geoip/package.nix
+++ b/pkgs/by-name/v2/v2ray-geoip/package.nix
@@ -3,21 +3,19 @@
   stdenvNoCC,
   fetchFromGitHub,
   pkgsBuildBuild,
-  jq,
-  moreutils,
   dbip-country-lite,
 }:
 
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-geoip";
-    version = "202501160051";
+    version = "202501190004";
 
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "geoip";
       tag = version;
-      hash = "sha256-WSi7xsjKqQT37lzkOY1WZwvx5RXNKO3aMwnMiMBwMdA=";
+      hash = "sha256-l5gz3w/80o2UwexzcJ1ALhQMcwqor9m/0RG3WOBeVAc=";
     };
 
     vendorHash = "sha256-nvJsifXF6u3eWqd9X0kGZxASEs/LX2dQraZAwgnw060=";
@@ -29,32 +27,20 @@ let
       maintainers = with lib.maintainers; [ nickcao ];
     };
   };
-  input = {
-    type = "maxmindMMDB";
-    action = "add";
-    args = {
-      uri = dbip-country-lite.mmdb;
-    };
-  };
 in
 
 stdenvNoCC.mkDerivation {
   inherit (generator) pname src;
   inherit (dbip-country-lite) version;
 
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-
-  postPatch = ''
-    jq '.input[0] |= ${builtins.toJSON input}' config.json | sponge config.json
-  '';
+  nativeBuildInputs = [ generator ];
 
   buildPhase = ''
     runHook preBuild
 
-    ${generator}/bin/geoip
+    mkdir -p db-ip
+    ln -s ${dbip-country-lite.mmdb} ./db-ip/dbip-country-lite.mmdb
+    geoip
 
     runHook postBuild
   '';
