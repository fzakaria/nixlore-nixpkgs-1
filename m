From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Sun, 22 Sep 2024 20:19:51 +0000
Message-ID: <341219.rc1770628084@nixpkgs.nixlore.dev>
In-Reply-To: <341219.patch.a3ccb7f562a9@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev> <341219.patch.a3ccb7f562a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#discussion_r1770628084
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -1,340 +1,124 @@
> -{ lib, stdenv, writeShellScript, buildFHSEnv, steam, mesa-demos-i686
> -, steam-runtime-wrapped, steam-runtime-wrapped-i686 ? null
> -, extraPkgs ? pkgs: [ ] # extra packages to add to targetPkgs
> -, extraLibraries ? pkgs: [ ] # extra packages to add to multiPkgs
> -, extraProfile ? "" # string to append to profile
> -, extraPreBwrapCmds ? "" # extra commands to run before calling bubblewrap (real default is at usage site)

Could this be reinstated? I need it: https://github.com/Atemu/nixos-config/blob/b705425db59a87afe9681508a0b4e6051be9b0f9/modules/gaming/module.nix#L39-L48 

```patch
diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 8b697e25268b..85b0ab83c2db 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -6,6 +6,7 @@
   extraPkgs ? pkgs: [ ], # extra packages to add to targetPkgs
   extraLibraries ? pkgs: [ ], # extra packages to add to multiPkgs
   extraProfile ? "", # string to append to profile
+  extraPreBwrapCmds ? "", # extra commands to run before calling bubblewrap (real default is at usage site)
   extraBwrapArgs ? [ ], # extra arguments to pass to bubblewrap (real default is at usage site)
   extraArgs ? "", # arguments to always pass to steam
   extraEnv ? { }, # Environment variables to pass to Steam
@@ -105,6 +106,8 @@ let
       "--bind-try /tmp/dumps /tmp/dumps"
     ] ++ extraBwrapArgs;
 
+    inherit extraPreBwrapCmds;
+
     meta =
       if steam != null
       then steam.meta // { mainProgram = name; }
```
