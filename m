From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: remove
Date: Mon, 03 Jun 2024 17:28:58 +0000
Message-ID: <316918.c2145758138@nixpkgs.nixlore.dev>
In-Reply-To: <316918@nixpkgs.nixlore.dev>
References: <316918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316918#issuecomment-2145758138
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing @aszlig . I suddenly thought that maybe it'd be nice to give a nicer `throw` message if the user uses `absubmit` in their `pluginOverrides`. I tested it with:

```patch
diff --git i/pkgs/tools/audio/beets/default.nix w/pkgs/tools/audio/beets/default.nix
index 513470b0ffd1..c33bc5beafad 100644
--- i/pkgs/tools/audio/beets/default.nix
+++ w/pkgs/tools/audio/beets/default.nix
@@ -107,6 +107,9 @@ in lib.makeExtensible (self: {
       python3Packages.pydata-sphinx-theme
     ];
   };
+  beetsDeprecated = self.beets.override {
+    pluginOverrides = {absubmit.enable = true;};
+  };
 
   alternatives = callPackage ./plugins/alternatives.nix { beets = self.beets-minimal; };
   copyartifacts = callPackage ./plugins/copyartifacts.nix { beets = self.beets-minimal; };
```

And this command:

```
$ nix build -Lf. beetsPackages.beetsDeprecated
error:
       … while calling a functor (an attribute set with a '__functor' attribute)

         at /home/doron/repos/nixpkgs/pkgs/tools/audio/beets/default.nix:110:21:

          109|   };
          110|   beetsDeprecated = self.beets.override {
             |                     ^
          111|     pluginOverrides = {absubmit.enable = true;};

       … while calling a functor (an attribute set with a '__functor' attribute)

         at /home/doron/repos/nixpkgs/lib/customisation.nix:144:43:

          143|       # Re-call the function but with different arguments
          144|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                           ^
          145|       # Change the result of the function call by applying g to it

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: beets evaluation error: Plugin absubmit was enabled in pluginOverrides, but it was deprecated. Remove it to fix evaluation.
```

Does it sound right to you?
