From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] task-master-ai: add missing dependency
Date: Fri, 20 Jun 2025 21:12:22 +0000
Message-ID: <418542.patch.171bf759efa6@nixpkgs.nixlore.dev>
In-Reply-To: <418542@nixpkgs.nixlore.dev>
References: <418542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418542/commits/171bf759efa64a9ff49813365694b469bf0cd3f2
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when running the following command

```sh
task-master init
```

it fails with the following error

```txt
Error: spawn node ENOENT
```
---
 pkgs/by-name/ta/task-master-ai/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ta/task-master-ai/package.nix b/pkgs/by-name/ta/task-master-ai/package.nix
index ee3f84e51d58..eb82ec8870b6 100644
--- a/pkgs/by-name/ta/task-master-ai/package.nix
+++ b/pkgs/by-name/ta/task-master-ai/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nodejs,
   nix-update-script,
 }:
 buildNpmPackage (finalAttrs: {
@@ -19,6 +20,8 @@ buildNpmPackage (finalAttrs: {
 
   dontNpmBuild = true;
 
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ nodejs ]}" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
