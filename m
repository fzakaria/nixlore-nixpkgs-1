From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets-unstable: unstable-2024-03-16 -> 2.0.0-unstable-2024-05-25
Date: Sat, 08 Jun 2024 19:15:10 +0000
Message-ID: <318334.c2156146570@nixpkgs.nixlore.dev>
In-Reply-To: <318334@nixpkgs.nixlore.dev>
References: <318334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318334#issuecomment-2156146570
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the very quick PR!
I tried running nixpkgs-review and all builds under beetsPackages failed.
Result of `nixpkgs-review pr 318334` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist
- beetsPackages.extrafiles
- beetsPackages.extrafiles.dist

  8 packages built:

- beets
- beets-unstable
- beets-unstable.dist
- beets-unstable.doc
- beets-unstable.man
- beets.dist
- beets.doc
- beets.man

I managed to make beets-minimal and extrafiles build by updating 2 test paths in builtin-plugins.nix:
```patch
diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
index 5717424c4768..87b090d6f6de 100644
--- a/pkgs/tools/audio/beets/builtin-plugins.nix
+++ b/pkgs/tools/audio/beets/builtin-plugins.nix
@@ -87,7 +87,7 @@
   mbcollection.testPaths = [ ];
   mbsubmit = { };
   mbsync = { };
-  metasync = { };
+  metasync.testPaths = [ ];
   missing.testPaths = [ ];
   mpdstats.propagatedBuildInputs = [ python3Packages.mpd2 ];
   mpdupdate = {
@@ -119,7 +119,7 @@
     propagatedBuildInputs = with python3Packages; [ pillow pyxdg ];
     wrapperBins = [ imagemagick ];
   };
-  types.testPaths = [ "test/test_types_plugin.py" ];
+  types.testPaths = [ "test/plugins/test_types_plugin.py" ];
   unimported.testPaths = [ ];
   web.propagatedBuildInputs = [ python3Packages.flask ];
   zero = { };
```
