From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] apptainer.passthru.tests.exec-image-in-linux-vm: init
Date: Sat, 18 Nov 2023 00:09:14 +0000
Message-ID: <268199.patch.96bda3075d5d@nixpkgs.nixlore.dev>
In-Reply-To: <268199@nixpkgs.nixlore.dev>
References: <268199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268199/commits/96bda3075d5d3db07980a20bfd5fc54e2f5dd06d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/singularity/generic.nix    | 52 +++++++++++++++----
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index 1cac1d4f16c6..7ebe14eeccb7 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -353,16 +353,50 @@ in
       inputsDefaultPath = lib.makeBinPath finalAttrs.defaultPathInputs;
       passthru = prevAttrs.passthru or { } // {
         inherit sourceFilesWithDefaultPaths;
-        tests = {
-          image-hello-cowsay = singularity-tools.buildImage {
-            name = "hello-cowsay";
-            contents = [
-              hello
-              cowsay
-            ];
-            singularity = finalAttrs.finalPackage;
+        tests =
+          {
+            image-hello-cowsay = singularity-tools.buildImage {
+              name = "hello-cowsay";
+              contents = [
+                hello
+                cowsay
+              ];
+              singularity = finalAttrs.finalPackage;
+            };
+          }
+          # Sylabs SingularityCE requires loop device to run images,
+          # which is not available in the Nix build sandbox.
+          // lib.optionalAttrs (projectName == "apptainer") {
+            exec-image-in-linux-vm = singularity-tools.runImageInLinuxVM { } (
+              runCommandLocal "test-exec-image-in-linux-vm"
+                {
+                  nativeBuildInputs = [ finalAttrs.finalPackage ];
+                  passthru = {
+                    singularity = finalAttrs.finalPackage;
+                  };
+                  inherit projectName;
+                  imageHelloCowsay = finalAttrs.passthru.tests.image-hello-cowsay;
+                  expected =
+                    runCommandLocal "expected-hello-cowsay"
+                      {
+                        nativeBuildInputs = [
+                          cowsay
+                          hello
+                        ];
+                      }
+                      ''
+                        hello | cowsay | tee "$out"
+                      '';
+                }
+                ''
+                  set -eu -o pipefail
+                  runHook preImageRun
+                  "$projectName" exec "$imageHelloCowsay" hello | "$projectName" exec "$imageHelloCowsay" cowsay | tee "$out"
+                  diff "$out" "$expected"
+                  runHook postImageRun
+                ''
+            );
           };
-        };
         gpuChecks = lib.optionalAttrs (projectName == "apptainer") {
           # Should be in tests, but Ofborg would skip image-hello-cowsay because
           # saxpy is unfree.
