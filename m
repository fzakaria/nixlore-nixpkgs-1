From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] refactor(chromium-bin): replace sha256 with hash
Date: Fri, 05 Jul 2024 01:09:51 +0000
Message-ID: <324701.patch.ee482c089a30@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/ee482c089a30b749cfacdfe0719bb7612bdd6749
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium-bin/default.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index 752f93143fc6..f76fefd9f15c 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -7,18 +7,18 @@ let
   specs = {
     aarch64-darwin = {
       arch = "Mac_Arm";
-      sha256 = "sha256-8FeYbXzMDoTVxeAaKe3F4SYRKDz2pirRj3BAF7gtCR8=";
+      hash = "sha256-8FeYbXzMDoTVxeAaKe3F4SYRKDz2pirRj3BAF7gtCR8=";
       version = "1169958";
     };
     x86_64-darwin = {
       arch = "Mac";
-      sha256 = "sha256-YVUPCu7+lpKksITsBncif2fqoo08iJ/+dCwnoftHpm8=";
+      hash = "sha256-YVUPCu7+lpKksITsBncif2fqoo08iJ/+dCwnoftHpm8=";
       version = "1171203";
     };
   };
   spec = specs.${stdenv.hostPlatform.system} or {
     arch = "";
-    sha25 = "";
+    hash = "";
     version = "";
   };
 in
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   version = spec.version;
   src = fetchzip {
     url = "https://commondatastorage.googleapis.com/chromium-browser-snapshots/${spec.arch}/${spec.version}/chrome-mac.zip";
-    sha256 = spec.sha256;
+    hash = spec.hash;
   };
 
   nativeBuildInputs = [ makeWrapper ];
