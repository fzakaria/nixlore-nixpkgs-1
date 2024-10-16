From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jam: add test for OS=UNKNOWN
Date: Wed, 16 Oct 2024 13:54:33 +0000
Message-ID: <349044.patch.b69e2e84e06f@nixpkgs.nixlore.dev>
In-Reply-To: <349044@nixpkgs.nixlore.dev>
References: <349044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349044/commits/b69e2e84e06f40b9ead2019e20e6ace673feca01
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jam/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ja/jam/package.nix b/pkgs/by-name/ja/jam/package.nix
index 584617180db6..65b02a15076b 100644
--- a/pkgs/by-name/ja/jam/package.nix
+++ b/pkgs/by-name/ja/jam/package.nix
@@ -87,6 +87,15 @@ stdenv.mkDerivation (finalAttrs: {
       package = finalAttrs.finalPackage;
       command = "jam -v";
     };
+    tests.os = testers.runCommand {
+      name = "${finalAttrs.finalPackage.name}-os";
+      nativeBuildInputs = [ finalAttrs.finalPackage ];
+      script = ''
+        echo 'echo $(OS) ;' > Jamfile
+        os=$(jam -d0)
+        [[ $os != UNKNOWN* ]] && touch $out
+      '';
+    };
   };
 
   meta = {
