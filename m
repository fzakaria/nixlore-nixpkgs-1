From: "Jasper Orschulko" <jasper@fancydomain.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] doctoc: remove dangling symlinks
Date: Tue, 20 May 2025 17:53:29 +0000
Message-ID: <409137.patch.16465e7384df@nixpkgs.nixlore.dev>
In-Reply-To: <409137@nixpkgs.nixlore.dev>
References: <409137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409137/commits/16465e7384dfe7fe2848b43c1dcae719508dcefa
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/409046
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
