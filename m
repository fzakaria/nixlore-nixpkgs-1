From: "Jasper Orschulko" <jasper@fancydomain.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doctoc: remove dangling symlinks
Date: Tue, 20 May 2025 12:29:41 +0000
Message-ID: <409056.patch.8013887864bb@nixpkgs.nixlore.dev>
In-Reply-To: <409056@nixpkgs.nixlore.dev>
References: <409056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409056/commits/8013887864bb0e19b7b9415ed32cc988766395a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/409046

(cherry picked from commit 5c380be4d39e4c5b0bfc0593817a3cd526cf5307)
---
 pkgs/by-name/do/doctoc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/do/doctoc/package.nix b/pkgs/by-name/do/doctoc/package.nix
index faded51f4431..1f7bde794ff3 100644
--- a/pkgs/by-name/do/doctoc/package.nix
+++ b/pkgs/by-name/do/doctoc/package.nix
@@ -18,6 +18,10 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-TbAnFpiN/v6xjQQznL/B180f0W48HPRqW21cO9XZhYA=";
 
+  postInstall = ''
+    find $out/lib/node_modules -xtype l -delete
+  '';
+
   dontNpmBuild = true;
 
   passthru.tests = {
