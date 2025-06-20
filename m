From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gaphor:_3.0.0_=E2=86=92_3.1.0;_overhaul_derivat?= =?utf-8?q?ion_builder?=
Date: Fri, 20 Jun 2025 18:09:33 +0000
Message-ID: <418335.c2992424555@nixpkgs.nixlore.dev>
In-Reply-To: <418335@nixpkgs.nixlore.dev>
References: <418335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418335#issuecomment-2992424555
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also seemingly safe to remove the `pango` attr from `buildInputs` since it's picked up by pygobject and gobject-introspection anyway.

```diff
diff --git a/pkgs/by-name/ga/gaphor/package.nix b/pkgs/by-name/ga/gaphor/package.nix
index 2474d1d08752..54c0f0d8554a 100644
--- a/pkgs/by-name/ga/gaphor/package.nix
+++ b/pkgs/by-name/ga/gaphor/package.nix
@@ -6,7 +6,6 @@
   wrapGAppsHook4,
   gtksourceview5,
   libadwaita,
-  pango,
   python3Packages,
   nix-update-script,
 }:
@@ -35,7 +34,6 @@ python3Packages.buildPythonApplication rec {
 
   buildInputs = [
     gtksourceview5
-    pango
     libadwaita
   ];
 
```
