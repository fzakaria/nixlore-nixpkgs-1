From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Tue, 19 Aug 2025 00:55:08 +0000
Message-ID: <371078.c3198846227@nixpkgs.nixlore.dev>
In-Reply-To: <371078@nixpkgs.nixlore.dev>
References: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-3198846227
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been running this for a few weeks (albeit without olympus and without the nixos module, since those are out of the scope of this PR), and the only diff I've had to make, besides running some updates, is this:

```diff
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index 694fc9ec7ea6..7664867a8dd4 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -5,6 +5,7 @@
   fetchzip,
   makeDesktopItem,
   writeShellScript,
+  vulkan-loader,
   autoPatchelfHook,
   runtimeShell,
 
@@ -196,6 +197,7 @@ buildFHSEnv {
     )
     + ''
       cd /${celesteHomeRelative}
+      export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:${lib.getLib vulkan-loader}/lib"
       exec ./Celeste-unwrapped "$@"
     ''
   );
```

This makes it so that you can add `--graphics vulkan` to the `launchFlags` parameter in order to fix some graphical glitches on some GPUs, including my laptop :)
