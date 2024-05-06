From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] netbsd: Remove unneded let-bind
Date: Mon, 06 May 2024 14:55:40 +0000
Message-ID: <309577.patch.56590dd7b387@nixpkgs.nixlore.dev>
In-Reply-To: <309577@nixpkgs.nixlore.dev>
References: <309577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309577/commits/56590dd7b38778f7c4c5506c99dafc4228c4c812
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index fd5e24aa7102..a770c96001a7 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -9,7 +9,7 @@ makeScopeWithSplicing' {
   f = (self: lib.packagesFromDirectoryRecursive {
     callPackage = self.callPackage;
     directory = ./pkgs;
-  } // (let inherit (self) mkDerivation; in {
+  } // {
 
     fetchNetBSD = path: version: sha256: fetchcvs {
       cvsRoot = ":pserver:anoncvs@anoncvs.NetBSD.org:/cvsroot";
@@ -133,5 +133,5 @@ makeScopeWithSplicing' {
       inherit (self) mknod;
     };
 
-  }));
+  });
 }
