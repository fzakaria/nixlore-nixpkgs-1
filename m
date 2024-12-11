From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kanidm: permit hydra to build unmaintained 1.3 release
Date: Wed, 11 Dec 2024 03:49:51 +0000
Message-ID: <364105.patch.1d444280fdaa@nixpkgs.nixlore.dev>
In-Reply-To: <364105@nixpkgs.nixlore.dev>
References: <364105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364105/commits/1d444280fdaaf9bde1756b1e6300a222ac3cb253
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building kanidm can take a non-trivial amount of time and compute resources.
We don't have any evidence of vulnerabilities and only marked it insecure
due to upstream dropping support

(cherry picked from commit 21b973775711b1609bc054e11acc8fa5c19c2e72)
---
 pkgs/top-level/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 838ac6ec3934..5621ebd0a2d7 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -35,6 +35,7 @@
     # so users choosing to allow don't have to rebuild them every time.
     permittedInsecurePackages = [
       "olm-3.2.16" # see PR #347899
+      "kanidm_1_3-1.3.3"
     ];
   }; }
 
