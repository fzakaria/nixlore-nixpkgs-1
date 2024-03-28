From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] buku-server: build bukuserver on Hydra
Date: Thu, 28 Mar 2024 20:58:06 +0000
Message-ID: <299838.patch.ce91f06f7f6f@nixpkgs.nixlore.dev>
In-Reply-To: <299838@nixpkgs.nixlore.dev>
References: <299838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299838/commits/ce91f06f7f6f7df2596e909dc68fe7187ff07f58
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3bab087bf0a..ae285fd2697d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6627,6 +6627,8 @@ with pkgs;
 
   buku = callPackage ../applications/misc/buku { };
 
+  buku-server = buku.override { withServer = true; };
+
   byzanz = callPackage ../applications/video/byzanz { };
 
   algolia-cli = callPackage ../development/tools/algolia-cli { };
