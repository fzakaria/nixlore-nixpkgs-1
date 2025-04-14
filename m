From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: symlinkJoin: regression - no longer works with lib.sources.sourceFilesBySuffices
Date: Mon, 14 Apr 2025 19:56:35 +0000
Message-ID: <398476.c2802844449@nixpkgs.nixlore.dev>
In-Reply-To: <398476@nixpkgs.nixlore.dev>
References: <398476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398476#issuecomment-2802844449
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version of symlinkJoin expects paths to be a list, where the old version worked with anything, because it was converting paths to a string

In your case this can be fixed either by wrapping paths in a list:

```diff
diff --git a/flake.nix b/flake.nix
index f3e3d40..52652f0 100644
--- a/flake.nix
+++ b/flake.nix
@@ -11,7 +11,7 @@
     pkgs = nixpkgs.legacyPackages.${system};
     s = pkgs.symlinkJoin {
       name = "s";
-      paths = pkgs.lib.sources.sourceFilesBySuffices ./. [ ".txt" ];
+      paths = [ (pkgs.lib.sources.sourceFilesBySuffices ./. [ ".txt" ]) ];
     };
   in
   {
```

Or by dropping the symlinkJoin altogether, because you only have one path, and symlinkJoin doesn't seem to do anything useful:

```diff
diff --git a/flake.nix b/flake.nix
index f3e3d40..5b1189b 100644
--- a/flake.nix
+++ b/flake.nix
@@ -9,10 +9,7 @@
   let
     system = "x86_64-linux";
     pkgs = nixpkgs.legacyPackages.${system};
-    s = pkgs.symlinkJoin {
-      name = "s";
-      paths = pkgs.lib.sources.sourceFilesBySuffices ./. [ ".txt" ];
-    };
+    s = pkgs.lib.sources.sourceFilesBySuffices ./. [ ".txt" ];
   in
   {
     packages.${system}.default = pkgs.writeText "testpkg" "path: ${s}";
```

Not sure if it is worth fixing on nixpkgs side, and what the correct fix would be in this case
