From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: 1.5.28 -> 1.5.29
Date: Sun, 18 Feb 2024 22:14:22 +0000
Message-ID: <277423.rc1493858437@nixpkgs.nixlore.dev>
In-Reply-To: <277423.patch.ee063453f4b6@nixpkgs.nixlore.dev>
References: <277423@nixpkgs.nixlore.dev> <277423.patch.ee063453f4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277423#discussion_r1493858437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix

It no longer builds for me when rebased onto `nixos-unstable`:

```
emojier.c: At top level:
emojier.c:9292:1: error: unknown type name 'pointer'; did you mean 'gpointer'?
 9292 | pointer*) array)[length]) {
      | ^~~~~~~
      | gpointer
emojier.c:9292:9: error: expected identifier or '(' before ')' token
 9292 | pointer*) array)[length]) {
      |         ^
emojier.c:9295:9: error: expected identifier or '(' before '}' token
 9295 |         }
      |         ^
emojier.c:9296:9: error: expected identifier or '(' before 'return'
 9296 |         return length;
      |         ^~~~~~
emojier.c:9297:1: error: expected identifier or '(' before '}' token
 9297 | }
      | ^
In file included from /nix/store/2cmlvrk52m9xs4saln8ahcgd2a36vwdn-glib-2.78.4-dev/include/glib-2.0/glib/gthread.h:34,
                 from /nix/store/2cmlvrk52m9xs4saln8ahcgd2a36vwdn-glib-2.78.4-dev/include/glib-2.0/glib/gasyncqueue.h:34,
                 from /nix/store/2cmlvrk52m9xs4saln8ahcgd2a36vwdn-glib-2.78.4-dev/include/glib-2.0/glib.h:34,
                 from /nix/store/5ns2aa5a9504v9jbgp3s0fwh9zb5k093-gtk+3-3.24.39-dev/include/gtk-3.0/gdk/gdkconfig.h:8,
                 from /nix/store/5ns2aa5a9504v9jbgp3s0fwh9zb5k093-gtk+3-3.24.39-dev/include/gtk-3.0/gdk/gdk.h:30,
                 from /nix/store/5ns2aa5a9504v9jbgp3s0fwh9zb5k093-gtk+3-3.24.39-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from candidatepanel.c:27:
```

**Edit:** Appears to have been transient. It built fine the second time.
