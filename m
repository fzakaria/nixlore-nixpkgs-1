From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] singhularity: add comment to defaultToSuid
Date: Thu, 25 Apr 2024 00:27:18 +0000
Message-ID: <306656.patch.770818b715de@nixpkgs.nixlore.dev>
In-Reply-To: <306656@nixpkgs.nixlore.dev>
References: <306656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306656/commits/770818b715de2fe20a8d6a03ea572ffda4998b74
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add comment above "defaultToSuid = true" to explain it
and to keep it multi-line after formatting.
---
 pkgs/applications/virtualization/singularity/packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
index 424bcaab832a..e26fd7fbbfeb 100644
--- a/pkgs/applications/virtualization/singularity/packages.nix
+++ b/pkgs/applications/virtualization/singularity/packages.nix
@@ -64,6 +64,9 @@ let
       extraMeta.homepage = "https://sylabs.io/";
     })
     {
+      # Sylabs SingularityCE builders defaults to set the SUID flag
+      # on UNIX-like platforms,
+      # and only have --without-suid but not --with-suid.
       defaultToSuid = true;
     };
 
