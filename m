From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: drop dependency on nettools
Date: Fri, 04 Jul 2025 04:38:39 +0000
Message-ID: <422278.patch.054ebe60c011@nixpkgs.nixlore.dev>
In-Reply-To: <422278@nixpkgs.nixlore.dev>
References: <422278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422278/commits/054ebe60c011dba4e9589ea3576af22e7532f0a4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a required dependency per [1] and indeed building without it
works just fine.

[1] https://www.kernel.org/doc/html/latest/process/changes.html#current-minimal-requirements
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 77eb4965bda1..16972d20dfd2 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPackages,
   runCommand,
-  nettools,
   bc,
   bison,
   flex,
@@ -214,7 +213,6 @@ lib.makeOverridable (
             flex
             perl
             bc
-            nettools
             openssl
             rsync
             gmp
