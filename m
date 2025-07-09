From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextflow: fix long run with slurm
Date: Wed, 09 Jul 2025 21:14:07 +0000
Message-ID: <423897.patch.fec44452ab8e@nixpkgs.nixlore.dev>
In-Reply-To: <423897@nixpkgs.nixlore.dev>
References: <423897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423897/commits/fec44452ab8e2aff8b8bb7faf7a7b8b5f805c30d
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nexflow requires userName, that is obtained from $USER.
The nix derivation somehows reset it.
Here we wrap nextflow command to force userName to $USER
at runtime.
---
 pkgs/by-name/ne/nextflow/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
index 612c1c2913c1..4692617c3efe 100644
--- a/pkgs/by-name/ne/nextflow/package.nix
+++ b/pkgs/by-name/ne/nextflow/package.nix
@@ -87,7 +87,8 @@ stdenv.mkDerivation (finalAttrs: {
           which
         ]
       } \
-      --set JAVA_HOME ${openjdk.home}
+      --set JAVA_HOME ${openjdk.home} \
+      --set NXF_OPTS "-Duser.name=\''${USER}"
   '';
 
   passthru.tests.default = nixosTests.nextflow;
