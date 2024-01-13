From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin-ffmpeg fails to build: Unknown option "--enable-libaribcaption".
Date: Sat, 13 Jan 2024 02:53:21 +0000
Message-ID: <280645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280645
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Jellyfin-ffmpeg overrides `ffmpeg_6-full` in a way that passes one version value (`6.1`) to the outer scope and a different value to the derivation scope (`6.0.1`). As a result `withAribcaption = true` is set and the build fails with `Unknown option "--enable-libaribcaption".`.

A rough fix looks like:
```diff
diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index 7109a5d6dfd1..0b398b41f73a 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -4,7 +4,9 @@
 , lib
 }:
 
-ffmpeg_6-full.overrideAttrs (old: rec {
+(ffmpeg_6-full.override{
+  withAribcaption = false; # ffmpeg_6-full sets this to true based on a meta version value of '6.1' not the '6.0.1' used below  
+}).overrideAttrs (old: rec {
   pname = "jellyfin-ffmpeg";
   version = "6.0.1-1";
```
Looks like https://github.com/NixOS/nixpkgs/issues/271863 also may change things in this area.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build -f <localnixpkgscheckout> jellyfin-ffmpeg`
2. build fails with `Unknown option "--enable-libaribcaption".`

### Expected behavior
Jellyfin-ffmpeg builds

### Additional context
https://github.com/NixOS/nixpkgs/pull/271905 bumped ffmpeg in several places. It uses the existing pattern for guarding against version inconsistencies: https://github.com/NixOS/nixpkgs/blob/8bb443b2b8d6bf55a6d65402435dc81f6369ebfd/pkgs/development/libraries/ffmpeg/generic.nix#L30 This doesn't work as the `version` value referenced is from the outer function scope passed in when creating `ffmpeg_6-full = ffmpeg_6.override{ ...` https://github.com/NixOS/nixpkgs/blob/8bb443b2b8d6bf55a6d65402435dc81f6369ebfd/pkgs/development/libraries/ffmpeg/6.nix#L1-L4 not the library `version` value set later in https://github.com/NixOS/nixpkgs/blob/8bb443b2b8d6bf55a6d65402435dc81f6369ebfd/pkgs/development/libraries/jellyfin-ffmpeg/default.nix#L7-L9.

### Notify maintainers
@arthsmn @justinas @Atemu

### Metadata
Building from current master

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280645
