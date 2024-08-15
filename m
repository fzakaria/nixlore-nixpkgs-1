From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcu: Properly keep src alive
Date: Thu, 15 Aug 2024 13:40:07 +0000
Message-ID: <334864.patch.bb3971cc2df0@nixpkgs.nixlore.dev>
In-Reply-To: <334864@nixpkgs.nixlore.dev>
References: <334864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334864/commits/bb3971cc2df0925a70a05303b17a1c875554e48e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5aa8ddf7e52637c7cb997e76818c94afb4bce274)
---
 pkgs/by-name/rc/rcu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 192b263d2b02..2f5387f51dfd 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -28,6 +28,7 @@ python3Packages.buildPythonApplication rec {
   in runCommand "${src-tarball.name}-unpacked" {} ''
     gunzip -ck ${src-tarball} | tar -xvf-
     mv rcu $out
+    ln -s ${src-tarball} $out/src
   '';
 
   patches = [
