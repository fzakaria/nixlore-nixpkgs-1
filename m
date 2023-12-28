From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] apptainer.gpuChecks.image-saxpy: needs more space since cuda12
Date: Thu, 28 Dec 2023 14:55:17 +0000
Message-ID: <277349.patch.95881ad606c2@nixpkgs.nixlore.dev>
In-Reply-To: <277349@nixpkgs.nixlore.dev>
References: <277349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277349/commits/95881ad606c2c93b9234869d1149ad564258a281
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/singularity/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index 85992e2abce9..081923851e95 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -289,8 +289,8 @@ in
           singularity-tools.buildImage {
             name = "saxpy";
             contents = [ cudaPackages.saxpy ];
-            memSize = 2048;
-            diskSize = 2048;
+            memSize = 8192;
+            diskSize = 8192;
             singularity = finalAttrs.finalPackage;
           })
         { };
