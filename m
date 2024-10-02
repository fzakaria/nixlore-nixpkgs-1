From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Wed, 02 Oct 2024 16:56:06 +0000
Message-ID: <344875.c2389159512@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2389159512
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying this:

```diff
diff --git a/pkgs/by-name/aw/aws-workspaces/package.nix b/pkgs/by-name/aw/aws-workspaces/package.nix
index d6f62acb50..d2ca9ad8c0 100644
--- a/pkgs/by-name/aw/aws-workspaces/package.nix
+++ b/pkgs/by-name/aw/aws-workspaces/package.nix
@@ -34,6 +34,7 @@
   libfido2,
   webkitgtk_4_1,
   atk,
+  wrapGAppsHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,6 +52,7 @@
   nativeBuildInputs = [
     autoPatchelfHook
     makeWrapper
+    wrapGAppsHook
   ];
```

Doesn't help:

```
❯ ./result/bin/workspacesclient

(workspacesclient:471359): GLib-GIO-ERROR **: 18:55:49.899: Settings schema 'com.amazon.workspacesclient.proxy' is not installed
fish: Job 1, './result/bin/workspacesclient' terminated by signal SIGTRAP (Trace or breakpoint trap)
❯
```
