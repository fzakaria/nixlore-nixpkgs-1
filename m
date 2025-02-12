From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] gradle: handle updates to .0 versions
Date: Wed, 12 Feb 2025 16:06:18 +0000
Message-ID: <381494.patch.6206e4b0071b@nixpkgs.nixlore.dev>
In-Reply-To: <381494@nixpkgs.nixlore.dev>
References: <381494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381494/commits/6206e4b0071b16186426194f841bd6d7e62f8a6f
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29503f955b8e94ce97824a20192484eb10e6f1ff)
---
 pkgs/development/tools/build-managers/gradle/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index be2434f41011..bf3b460da32d 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -276,7 +276,13 @@ rec {
           // lib.optionalAttrs (updateAttrPath != null) {
             updateScript = nix-update-script {
               attrPath = updateAttrPath;
-              extraArgs = [ "--url=https://github.com/gradle/gradle" ];
+              extraArgs = [
+                "--url=https://github.com/gradle/gradle"
+                # Gradle’s .0 releases are tagged as `vX.Y.0`, but the actual
+                # release version omits the `.0`, so we’ll wanto to only capture
+                # the version up but not including the the trailing `.0`.
+                "--version-regex=^v(\\d+\\.\\d+(?:\\.[1-9]\\d?)?)(\\.0)?$"
+              ];
             };
           };
 
