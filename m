From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apptainer, singularity: add passthru.tests.manualTests.run-image-hello-cowsay
Date: Thu, 14 Mar 2024 07:22:20 +0000
Message-ID: <295810.patch.4c98af71516b@nixpkgs.nixlore.dev>
In-Reply-To: <295810@nixpkgs.nixlore.dev>
References: <295810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295810/commits/4c98af71516b53f09f01675027ccd43a48b2fbe6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/singularity/generic.nix          | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index f9d1b78b869c..d738a7c8793f 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -53,6 +53,7 @@ in
 , squashfuse
   # Test dependencies
 , singularity-tools
+, writeShellScriptBin
 , cowsay
 , hello
   # Overridable configurations
@@ -280,6 +281,18 @@ in
         contents = [ hello cowsay ];
         singularity = finalAttrs.finalPackage;
       };
+      # Run the packages to test. E.g.
+      # nix run .#apptainer.manualTests.run-image-hello-cowsay
+      manualTests = lib.recurseIntoAttrs {
+        run-image-hello-cowsay =
+          let
+            image = finalAttrs.finalPackage.passthru.tests.image-hello-cowsay;
+            exe = lib.getExe finalAttrs.finalPackage;
+          in
+          writeShellScriptBin "test-run-image-hello-cowsay" ''
+            ${exe} exec ${image} hello | ${exe} exec ${image} cowsay
+          '';
+      };
     };
     gpuChecks = lib.optionalAttrs (projectName == "apptainer") {
       # Should be in tests, but Ofborg would skip image-hello-cowsay because
