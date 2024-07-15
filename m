From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableFakechroot` doesn't work on darwin
Date: Mon, 15 Jul 2024 09:18:54 +0000
Message-ID: <327311.c2228048575@nixpkgs.nixlore.dev>
In-Reply-To: <327311@nixpkgs.nixlore.dev>
References: <327311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327311#issuecomment-2228048575
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say in the meantime we could just add a check if you're on darwin and then spit out a better error message.

Yes, I think this should do it:

```diff
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 3319551480a..aac4b3eeaaa 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -23,6 +23,7 @@
 , runtimeShell
 , shadow
 , skopeo
+, stdenv
 , storeDir ? builtins.storeDir
 , substituteAll
 , symlinkJoin
@@ -917,6 +918,9 @@ rec {
       assert
       (lib.assertMsg (maxLayers > 1)
         "the maxLayers argument of dockerTools.buildLayeredImage function must be greather than 1 (current value: ${toString maxLayers})");
+      assert
+      (lib.assertMsg (enableFakechroot -> !stdenv.isDarwin)
+        "cannot use enableFakechroot on Darwin");
       let
         baseName = baseNameOf name;
```

Can you test the patch above?

> Last time I checked `fakeroot` does LD_PRELOAD wrong on macOS.

Interesting... I've made the assumption based on the presence of [the brew package](https://formulae.brew.sh/formula/fakeroot). The page claims macOS support, on Intel and Apple silicon, on both Darwin and 64-bit Linux. Maybe they're applying Darwin compatibility patches?
