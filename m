From: "Robert Kovacsics" <robert.kovacsics@cambridgeconsultants.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resynthesizer: Switch to Scheme UI plugin
Date: Fri, 18 Apr 2025 21:59:01 +0000
Message-ID: <399870.patch.bc172f0f72c4@nixpkgs.nixlore.dev>
In-Reply-To: <399870@nixpkgs.nixlore.dev>
References: <399870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399870/commits/bc172f0f72c41e4d43ccac3437d2f05a573486eb
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original plugin (on the resynthesizer3 branch) links to the
gimp-resynthesizer-scm as a gimp 2 compatible version of the plugin that
is still usable. See the bottom of
https://github.com/bootchk/resynthesizer/tree/resynthesizer3?tab=readme-ov-file

Fixes #305017
---
 .../graphics/gimp/plugins/default.nix             | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 9c86343599b1..c2f793fcc9be 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -224,19 +224,14 @@ lib.makeScope pkgs.newScope (
         Filters/Render/Texture...
       */
       pname = "resynthesizer";
-      version = "2.0.3";
+      version = "0-unstable-2024-02-03";
       buildInputs = with pkgs; [ fftw ];
       nativeBuildInputs = with pkgs; [ autoreconfHook ];
-      makeFlags = [ "GIMP_LIBDIR=${placeholder "out"}/${gimp.targetLibDir}" ];
       src = fetchFromGitHub {
-        owner = "bootchk";
-        repo = "resynthesizer";
-        rev = "v${version}";
-        sha256 = "1jwc8bhhm21xhrgw56nzbma6fwg59gc8anlmyns7jdiw83y0zx3j";
-      };
-
-      meta = {
-        broken = gimp.majorVersion != "2.0";
+        owner = "itr-tert";
+        repo = "gimp-resynthesizer-scm";
+        rev = "c44500b86e298433c32b0a4b05caf63b8811f959";
+        hash = "sha256-Zc1wJaT7a9GCa6EaoyAwXaHk59lYYwrEHY1KGbPu6ic=";
       };
     };
 
