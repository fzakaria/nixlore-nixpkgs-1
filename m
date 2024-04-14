From: "the-furry-hubofeverything" <hubblethewolverine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: Switch to fetchFromGitea
Date: Sun, 14 Apr 2024 22:04:39 +0000
Message-ID: <304116.patch.162275504b96@nixpkgs.nixlore.dev>
In-Reply-To: <304116@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116/commits/162275504b9631ff839e6043a4001b84d800dcd2
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/default.nix | 31 ++++++++++++++++++----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 8266f4bfd067..f5174418fc9a 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -16,7 +16,8 @@
   cudaSupport ? config.cudaSupport,
   dbus,
   embree,
-  fetchurl,
+  fetchFromGitea,
+  fetchgit,
   fetchzip,
   ffmpeg,
   fftw,
@@ -101,10 +102,30 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "blender";
   version = "4.1.0";
 
-  src = fetchurl {
-    url = "https://download.blender.org/source/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    hash = "sha256-3AAtguPDQMk4VcZoRzDQGAG2aaKbHMa3XuuZC6aecj8=";
-  };
+  srcs = [
+    (fetchgit {
+      name = "source";
+      url = "https://projects.blender.org/blender/blender.git";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-4LtBOufcaUJP49QxT9/EcFVjNbyvGf/gYFoVtljod1Y=";
+      fetchLFS = true;
+    })
+    (fetchFromGitea {
+      name = "addons";
+      domain = "projects.blender.org";
+      owner = "blender";
+      repo = "blender-addons";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-OHEUtGiubZNf3nsT4LfHuGyOhfVPk2H3osZ1lWJL4jI=";
+    })
+  ];
+
+  sourceRoot = "source";
+
+  prePatch = ''
+    mkdir scripts/addons
+    cp -Rv --no-preserve=all ../addons/* scripts/addons
+  '';
 
   patches = [ ./draco.patch ] ++ lib.optional stdenv.isDarwin ./darwin.patch;
 
