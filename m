From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] cuda-modules: update note on use of lndir from path
Date: Wed, 10 Jan 2024 02:36:54 +0000
Message-ID: <279952.patch.49676c7cf885@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/49676c7cf88588a29e781432a8f2a136aa41a7db
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/generic-builders/manifest.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index d47b979b7029..d0d023f565c6 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -314,9 +314,9 @@ backendStdenv.mkDerivation (
 
     # For each output, create a symlink to it in the out output.
     # NOTE: We must recreate the out output here, because the setup hook will have deleted it if it was empty.
-    # TODO: Previously we used `meta.getExe lndir` to get the path to lndir, but that doesn't work under
-    # cross-compilation -- whatever machinery Nixpkgs uses to get a version built for hostPlatform (so it can run
-    # during the build) doesn't extend to `meta.getExe`.
+    # NOTE: Rely on nativeBuildInputs adding lndir to the path because meta.getExe has no concept of spliced
+    # attributes and will select the hostPlatform variant instead of the buildPlatform variant.
+    # TODO(@connorbaker): This should be removed when https://github.com/NixOS/nixpkgs/issues/271792 is resolved.
     postPatchelf = ''
       mkdir -p "$out"
       for output in $(getAllOutputNames); do
