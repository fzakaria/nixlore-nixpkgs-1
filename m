From: "tianze0926" <tianze0926@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `'targetPlatforms' missing` when `nixos-rebuild` with `nixpkgs` >= `nixos-unstable` in flake
Date: Wed, 16 Oct 2024 13:51:46 +0000
Message-ID: <348832.c2416912083@nixpkgs.nixlore.dev>
In-Reply-To: <348832@nixpkgs.nixlore.dev>
References: <348832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348832#issuecomment-2416912083
X-GitHub-Login: tianze0926
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case I had been including wezterm in my flake, which uses `nixos-unstable` while wezterm uses `nixpkgs-unstable`. And removing the `inputs.nixpkgs.follows` statement fixed the error:
```diff
--- a/flake.nix
+++ b/flake.nix
@@ -2,10 +2,7 @@
   description = "My personal NUR repository";
   inputs = {
     nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
-    wezterm = {
-      url = "github:wez/wezterm?dir=nix";
-      inputs.nixpkgs.follows = "nixpkgs";
-    };
+    wezterm.url = "github:wez/wezterm?dir=nix";
   };
   outputs = { self, nixpkgs, ... } @ inputs:
     let
```
