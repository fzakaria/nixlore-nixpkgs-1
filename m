From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pretix: expose as python module to local package set
Date: Wed, 04 Jun 2025 00:03:09 +0000
Message-ID: <413754.patch.8e800c4bc44d@nixpkgs.nixlore.dev>
In-Reply-To: <413754@nixpkgs.nixlore.dev>
References: <413754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413754/commits/8e800c4bc44d908b27509a00a2b50dade8f9b154
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows consuming pretix as a library for tests.

(cherry picked from commit d1ff75196d6484561179387566b08c8f6be38d11)
---
 pkgs/by-name/pr/pretix/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 9c735d4dd548..9010cafc9526 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -7,6 +7,7 @@
   python3,
   gettext,
   nixosTests,
+  pretix,
   plugins ? [ ],
 }:
 
@@ -35,6 +36,7 @@ let
         };
       };
 
+      pretix = self.toPythonModule pretix;
       pretix-plugin-build = self.callPackage ./plugin-build.nix { };
     };
   };
