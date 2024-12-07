From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] kanidm: permit hydra to build unmaintained 1.3 release
Date: Sat, 07 Dec 2024 23:47:29 +0000
Message-ID: <362977.patch.c8e6d1210196@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/c8e6d12101969ce82cca3ad9ea78a462188bc81c
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building kanidm can take a non-trivial amount of time and compute resources.
We don't have any evidence of vulnerabilities and only marked it insecure
due to upstream dropping support
---
 pkgs/top-level/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 24683706ab8d..0140f0bd9d6a 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -35,6 +35,7 @@
     # so users choosing to allow don't have to rebuild them every time.
     permittedInsecurePackages = [
       "olm-3.2.16" # see PR #347899
+      "kanidm_1_3-1.3.3"
     ];
   }; }
 
