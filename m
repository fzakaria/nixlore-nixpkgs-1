From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydra-check: 2.0.1 -> 2.0.3
Date: Sun, 02 Feb 2025 07:52:52 +0000
Message-ID: <378570.r2588488241@nixpkgs.nixlore.dev>
In-Reply-To: <378570@nixpkgs.nixlore.dev>
References: <378570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378570#pullrequestreview-2588488241
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While we are at it, might as well add a `versionCheckHook`? :laughing: e.g.
```patch
From 289d5c708648a63b19d376ebdfb7b2bcf07e2fff Mon Sep 17 00:00:00 2001
From: Bryan Lai <bryanlais@gmail.com>
Date: Sun, 2 Feb 2025 15:34:03 +0800
Subject: [PATCH] hydra-check: add versionCheckHook & doInstallCheck

See: https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
---
 pkgs/by-name/hy/hydra-check/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
index 46823dab7d69..dd1e363c7f1a 100644
--- a/pkgs/by-name/hy/hydra-check/package.nix
+++ b/pkgs/by-name/hy/hydra-check/package.nix
@@ -6,6 +6,7 @@
   openssl,
   stdenv,
   installShellFiles,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -37,6 +38,12 @@ rustPlatform.buildRustPackage rec {
       --zsh <($out/bin/hydra-check --shell-completion zsh)
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
   meta = {
     description = "Check hydra for the build status of a package";
     homepage = "https://github.com/nix-community/hydra-check";
```
This is implemented [upstream](https://github.com/nix-community/hydra-check/blob/85de859f5c93a6ac9392c4563d7dcec13bedf4df/package.nix#L29-L35) and it makes sure that we do use the correct git source & hash. I often mess that up :laughing:

Reviewed-by: bryango <bryango@users.noreply.github.com>
