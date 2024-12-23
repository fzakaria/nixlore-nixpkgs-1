From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.9.0
Date: Mon, 23 Dec 2024 19:45:09 +0000
Message-ID: <367376.c2560217674@nixpkgs.nixlore.dev>
In-Reply-To: <367376@nixpkgs.nixlore.dev>
References: <367376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367376#issuecomment-2560217674
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue comes from the following line: https://github.com/supermerill/SuperSlicer/blob/master/src/occt_wrapper/CMakeLists.txt#L22

It's really strange that the `super-slicer` derivation is coupled to the `prusa-slicer` one like this, since the former is lagging behind a lot still. They really should be independent packages with their own build requirements these days.

In any case, since `super-slicer` hardcodes the dependency on OCCT-7.6.2 and `prusa-slicer` pins it to 7.6.1, I think you need to override it "back" in `super-slicer.nix`, something like this:

```diff
--- a/super-slicer.nix
+++ b/super-slicer.nix  
@@ -6,6 +6,7 @@
   wxGTK31,
   prusa-slicer,
   libspnav,
+  opencascade-occt_7_6
 }:
 let
   appname = "SuperSlicer";
@@ -129,7 +130,10 @@ let
       fetchSubmodules = true;
     };
   });
-  prusa-slicer-wxGTK-override = prusa-slicer.override { wxGTK-override = wxGTK31-prusa; };
+  prusa-slicer-dependencies-override = prusa-slicer.override { 
+    wxGTK-override = wxGTK31-prusa; 
+    opencascade-occt_7_6_1 = opencascade-occt_7_6;
+  };
   allVersions = builtins.mapAttrs (
-    _name: version: (prusa-slicer-wxGTK-override.overrideAttrs (override version))
+    _name: version: (prusa-slicer-dependencies-override.overrideAttrs (override version))
   ) versions;
```

It looks a bit hacky, with the argument `opencascade-occt_7_6_1` being set to (effectively) `opencascade-occt-7_6_2` but I think it's inevitable when it's coupled like this. The other option would be to patch SuperSlicer to downgrade the required version. Surely it would encounter the same bug that caused PrusaSlicer to pin it in the first place, so it could make sense: https://github.com/prusa3d/PrusaSlicer/commit/c6a02106fd1d3caa9a48a6b7c2bdd04546b24485#diff-54d1bb7ea7d9b83fb3c587bc042046732a50bb843a067cd86c445bafbb6ba1eeR7
