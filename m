From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usql: fix build with clang 12+
Date: Sat, 25 Nov 2023 02:53:42 +0000
Message-ID: <269778.patch.aa8fed1cb4f2@nixpkgs.nixlore.dev>
In-Reply-To: <269778@nixpkgs.nixlore.dev>
References: <269778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269778/commits/aa8fed1cb4f2a0fbb6f51613d2f1dd823398446a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #166205

(cherry picked from commit 811294e5f07c03a4fe8e76a0a052c4b4dd5929c4)
---
 pkgs/by-name/us/usql/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/us/usql/package.nix b/pkgs/by-name/us/usql/package.nix
index 2faeda9b09b9..07cada7aed51 100644
--- a/pkgs/by-name/us/usql/package.nix
+++ b/pkgs/by-name/us/usql/package.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , fetchFromGitHub
 , buildGoModule
 , unixODBC
@@ -49,6 +50,11 @@ buildGoModule rec {
     "no_adodb"
   ];
 
+  # Work around https://github.com/NixOS/nixpkgs/issues/166205.
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
+  };
+
   ldflags = [
     "-s"
     "-w"
