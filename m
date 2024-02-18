From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: add proposed upstream fix for split-window regression
Date: Sun, 18 Feb 2024 22:29:21 +0000
Message-ID: <289789.r1887343810@nixpkgs.nixlore.dev>
In-Reply-To: <289789@nixpkgs.nixlore.dev>
References: <289789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289789#pullrequestreview-1887343810
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If this way of testing is equivalent/accepted, then yes, this works for me on 1x`x86_64-linux` NixOS (the config change/patch was introduced through home-manager).

```nix
diff --git a/home-manager/programs/terminal/tmux.nix b/home-manager/programs/terminal/tmux.nix
index aae6d8f..46836cf 100644
--- a/home-manager/programs/terminal/tmux.nix
+++ b/home-manager/programs/terminal/tmux.nix
@@ -53,4 +53,23 @@ in {
       '')
     ];
   };
+  nixpkgs.overlays = [
+    (final: prev: {
+      tmux = prev.tmux.overrideAttrs (old: {
+        patches =
+          (old.patches or [])
+          ++ [
+            (
+              # For context, see:
+              # https://github.com/NixOS/nixpkgs/pull/289789/files
+              # TODO: Remove when fixed
+              pkgs.fetchpatch {
+                url = "https://github.com/tmux/tmux/commit/2d1afa0e62a24aa7c53ce4fb6f1e35e29d01a904.diff";
+                hash = "sha256-mDt5wy570qrUc0clGa3GhZFTKgL0sfnQcWJEJBKAbKs=";
+              }
+            )
+          ];
+      });
+    })
+  ];
 }
```

EDIT: Formatting

Reviewed-by: x10an14 <x10an14@users.noreply.github.com>
