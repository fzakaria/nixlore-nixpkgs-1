From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Tue, 29 Apr 2025 13:40:21 +0000
Message-ID: <356477.c2838967033@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2838967033
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > TBH, I *never saw the `config.warnings` before, and I wonder who looks at it.
> 
> nixos-rebuild does, it is how all module warnings work.

So my experience with `nixos-rebuild dry-build` is incorrect? I use flakes, and I verified that my `flake.lock` uses [`07dde5f`](https://github.com/NixOS/nixpkgs/pull/356477/commits/07dde5f4c4682fe96b645724f6f46277c964871e). Here's my `diff`:

```diff
diff --git i/flake.lock w/flake.lock
index 971f38a..8312527 100644
--- i/flake.lock
+++ w/flake.lock
@@ -256,16 +256,16 @@
     },
     "nixpkgs": {
       "locked": {
-        "lastModified": 1744932701,
-        "narHash": "sha256-fusHbZCyv126cyArUwwKrLdCkgVAIaa/fQJYFlCEqiU=",
-        "owner": "nixos",
+        "lastModified": 1745852681,
+        "narHash": "sha256-dOrhVuqlkM6VyLG3EaZDcd2NW6y7zLEhq8/MFbH8wqM=",
+        "owner": "musjj",
         "repo": "nixpkgs",
-        "rev": "b024ced1aac25639f8ca8fdfc2f8c4fbd66c48ef",
+        "rev": "07dde5f4c4682fe96b645724f6f46277c964871e",
         "type": "github"
       },
       "original": {
-        "owner": "nixos",
-        "ref": "nixos-unstable",
+        "owner": "musjj",
+        "ref": "extra-locales",
         "repo": "nixpkgs",
         "type": "github"
       }
diff --git i/flake.nix w/flake.nix
index 9aca58e..d9a73b6 100644
--- i/flake.nix
+++ w/flake.nix
@@ -1,6 +1,6 @@
 {
   inputs = {
-    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
+    nixpkgs.url = "github:musjj/nixpkgs/extra-locales";
     syncthing-private.url = "gitlab:doronbehar/nixos-syncthing-directories";
     nix-xilinx = {
       inputs.nixpkgs.follows = "nixpkgs";
diff --git i/locale.nix w/locale.nix
index b38a276..b74abd8 100644
--- i/locale.nix
+++ w/locale.nix
@@ -3,11 +3,10 @@
 {
   config = {
     # Select internationalisation properties.
-    i18n = lib.optionalAttrs (config.networking.hostName != "vps") {
-      defaultLocale = "en_IL.UTF-8";
+    i18n = {
+      defaultLocale = "he_IL.UTF-8";
       supportedLocales = [
         "en_IL/UTF-8"
-        "he_IL.UTF-8/UTF-8"
       ];
     };
     # Makes switching to Hebrew etc possible on the console
```

If `nixos-rebuild` looks at `config.warnings`, why don't I see it when I run `nixos-rebuild dry-build`?
