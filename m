From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: add darwin to platforms for non darwin platforms
Date: Fri, 18 Jul 2025 15:26:59 +0000
Message-ID: <412303.c3089849093@nixpkgs.nixlore.dev>
In-Reply-To: <412303@nixpkgs.nixlore.dev>
References: <412303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412303#issuecomment-3089849093
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like this would be good? This is imo the logical place to do it. No impacted packages according to nixpkgs-review (applied to the other electron versions too).

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5a5df1edd29..a0f82862cae6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6835,10 +6835,15 @@ with pkgs;
   electron_33 = electron_33-bin;
   electron_34 = electron_34-bin;
   electron_35 =
-    if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_35 then
-      electron-source.electron_35
-    else
-      electron_35-bin;
+    (if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_35 then
+        electron-source.electron_35
+      else
+        electron_35-bin
+    ).overrideAttrs (old: {
+      meta = old.meta // {
+        platforms =
+          electron-source.electron_35.meta.platforms
+          ++ electron_35-bin.meta.platforms;
+      };
+    });
   electron_36 =
     if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_36 then
       electron-source.electron_36
```

Or maybe make it some sort of meta package
