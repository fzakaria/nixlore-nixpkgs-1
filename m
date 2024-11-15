From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] gradle: handle updates to .0 versions
Date: Fri, 15 Nov 2024 08:58:19 +0000
Message-ID: <356109.patch.29503f955b8e@nixpkgs.nixlore.dev>
In-Reply-To: <356109@nixpkgs.nixlore.dev>
References: <356109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356109/commits/29503f955b8e94ce97824a20192484eb10e6f1ff
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 8245da6875d3..4d5bd1870e8d 100644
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
 
