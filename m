From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rav1e: add some key reverse dependencies to passthru.tests
Date: Sun, 31 Dec 2023 19:02:18 +0000
Message-ID: <277957.patch.95c714bc0a0f@nixpkgs.nixlore.dev>
In-Reply-To: <277957@nixpkgs.nixlore.dev>
References: <277957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277957/commits/95c714bc0a0f445fb1d007639b5ce958a215675c
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/rav1e/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/video/rav1e/default.nix b/pkgs/tools/video/rav1e/default.nix
index 859e523dfa65..bf99fd5ee015 100644
--- a/pkgs/tools/video/rav1e/default.nix
+++ b/pkgs/tools/video/rav1e/default.nix
@@ -11,6 +11,10 @@
 , libiconv
 , Security
 , buildPackages
+
+# for passthru.tests
+, ffmpeg
+, libheif
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -51,6 +55,11 @@ rustPlatform.buildRustPackage rec {
     ${rust.envVars.setEnv} cargo cinstall --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
   '';
 
+  passthru.tests = {
+    inherit libheif;
+    ffmpeg = ffmpeg.override { withRav1e = true; };
+  };
+
   meta = with lib; {
     description = "The fastest and safest AV1 encoder";
     longDescription = ''
