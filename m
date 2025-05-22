From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp3Plugins.resynthesizer3: init at 3.0
Date: Thu, 22 May 2025 23:51:17 +0000
Message-ID: <409962.patch.085d1e858bda@nixpkgs.nixlore.dev>
In-Reply-To: <409962@nixpkgs.nixlore.dev>
References: <409962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409962/commits/085d1e858bdafa8d1de864e6bf046599107cdbf4
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/gimp/plugins/default.nix         | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 9c86343599b1..5e6c2a7ed2f3 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -240,6 +240,35 @@ lib.makeScope pkgs.newScope (
       };
     };
 
+    resynthesizer3 = pluginDerivation rec {
+      /*
+        menu:
+        Edit/Fill with Pattern Seamless...
+        Filters/Enhance/Heal Selection...
+        Filters/Enhance/Heal Transparency...
+        Filters/Enhance/Uncrop...
+        Filters/Map/Resynthesize...
+        Filters/Map/Style...
+        Filters/Render/Texture...
+      */
+      pname = "resynthesizer";
+      version = "3.0";
+      nativeBuildInputs = with pkgs; [
+        meson
+        ninja
+      ];
+      src = fetchFromGitHub {
+        owner = "bootchk";
+        repo = "resynthesizer";
+        rev = "v${version}";
+        hash = "sha256-/Py5R1RxiftTR0z++mQzgTn/J9v4p8efuGZSfhe6FfA=";
+      };
+
+      meta = {
+        broken = gimp.majorVersion != "3.0";
+      };
+    };
+
     texturize = pluginDerivation {
       pname = "texturize";
       version = "2.2+unstable=2021-12-03";
