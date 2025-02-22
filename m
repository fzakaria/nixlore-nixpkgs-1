From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins.obs-source-clone: 0.1.4-unstable-2024-02-19 -> 0.1.5
Date: Sat, 22 Feb 2025 15:14:00 +0000
Message-ID: <384267.patch.8b2e6a71728a@nixpkgs.nixlore.dev>
In-Reply-To: <384267@nixpkgs.nixlore.dev>
References: <384267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384267/commits/8b2e6a71728ace5504b089ce359d477147c66d33
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-source-clone.nix      | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix
index e6a4f7a98918..4229602144e9 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix
@@ -6,15 +6,15 @@
   obs-studio,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-source-clone";
-  version = "0.1.4-unstable-2024-02-19";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-source-clone";
-    rev = "d1524d5d932d6841a1fbd6061cc4a0033fb615b7";
-    hash = "sha256-W9IIIGQdreI2FQGii5NUB5tVHcqsiYAKTutOHEPCyms=";
+    tag = finalAttrs.version;
+    hash = "sha256-0rBtFPfqVvB333eeWRpVe4TgrJTiBTIzsV/SSe3EgOc=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -36,4 +36,4 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
-}
+})
