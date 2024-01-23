From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] apptainer: build an image with an MPI sample as a test
Date: Tue, 23 Jan 2024 03:09:30 +0000
Message-ID: <283071.patch.206d75798e04@nixpkgs.nixlore.dev>
In-Reply-To: <283071@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071/commits/206d75798e04eb5bf9ec6e3e9ef7e15327a5c2ef
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c920deb49a83cf504b251588e9e2210a674ff407)
---
 .../virtualization/singularity/generic.nix             | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index 85992e2abce9..2a3065baa3b3 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -280,6 +280,16 @@ in
         contents = [ hello cowsay ];
         singularity = finalAttrs.finalPackage;
       };
+      image-mpich-samples = callPackage
+        ({ singularity-tools, mpich }:
+          singularity-tools.buildImage {
+            name = mpich.tests.samples.name;
+            contents = [ mpich.tests.samples ];
+            memSize = 4096;
+            diskSize = 4096;
+            singularity = finalAttrs.finalPackage;
+          })
+        { };
     };
     gpuChecks = lib.optionalAttrs (projectName == "apptainer") {
       # Should be in tests, but Ofborg would skip image-hello-cowsay because
