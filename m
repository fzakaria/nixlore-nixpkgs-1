From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Wed, 29 May 2024 20:09:15 +0000
Message-ID: <311004.c2138181633@nixpkgs.nixlore.dev>
In-Reply-To: <311004@nixpkgs.nixlore.dev>
References: <311004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311004#issuecomment-2138181633
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With help from @SuperSamus, I've gotten to the bottom of the issue now. There was no `GST_PLUGIN_SYSTEM_PATH_1_0` var that bottles propagated, and when gstreamer tried to canonicalize libgstreamer path (and later on reuses that path for fallback plugin dir), it started looking in a different dir from before

> Might or might not be a proper fix, but my [game launcher repo](https://github.com/ezKEa/aagl-gtk-on-nix) was seeing the same problem on unstable branch, fixed by [adding GStreamer and it's plugins to buildInputs](https://github.com/ezKEa/aagl-gtk-on-nix/commit/1e7b0b5d93401923b6645959dff4ca912d27c791), where wrapGAppsHook4 will see them and set the appropriate env vars correctly (as documented [here](https://github.com/NixOS/nixpkgs/blob/cab94ab46e676b5c6aaf98ad602d9b8ed14191dd/doc/languages-frameworks/gnome.section.md?plain=1#L127)). The [lutris](https://github.com/NixOS/nixpkgs/blob/cab94ab46e676b5c6aaf98ad602d9b8ed14191dd/pkgs/applications/misc/lutris/default.nix#L98-L105) package seems to have incidentally already been doing this, which is what led me to try it as a solution.

This sort of also works by accident, and I imagine it only works for 64bit-on-64bit too

The proper solution is probably for the fhsenv to set a `profile` of `export GST_PLUGIN_SYSTEM_PATH_1_0=/lib/gstreamer-1.0:/lib32/gstreamer-1.0`, like the following diff:

```diff
diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
index fd0d38f69892..a8d7e0cd5764 100644
--- a/pkgs/applications/misc/bottles/fhsenv.nix
+++ b/pkgs/applications/misc/bottles/fhsenv.nix
@@ -94,6 +94,10 @@ let fhsEnv = {
     ] ++ xorgDeps pkgs
     ++ gstreamerDeps pkgs
     ++ extraLibraries pkgs;
+
+    profile = ''
+      export GST_PLUGIN_SYSTEM_PATH_1_0=/lib/gstreamer-1.0:/lib32/gstreamer-1.0
+    '';
 };
 in
 symlinkJoin {
```
