From: "ezKEa" <ezKEa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Thu, 16 May 2024 13:41:39 +0000
Message-ID: <311004.c2115285287@nixpkgs.nixlore.dev>
In-Reply-To: <311004@nixpkgs.nixlore.dev>
References: <311004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311004#issuecomment-2115285287
X-GitHub-Login: ezKEa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might or might not be a proper fix, but my [game launcher repo](https://github.com/ezKEa/aagl-gtk-on-nix) was seeing the same problem on unstable branch, fixed by [adding GStreamer and it's plugins to buildInputs](https://github.com/ezKEa/aagl-gtk-on-nix/commit/1e7b0b5d93401923b6645959dff4ca912d27c791), where wrapGAppsHook4 will see them and set the appropriate env vars correctly (as documented [here](https://github.com/NixOS/nixpkgs/blob/cab94ab46e676b5c6aaf98ad602d9b8ed14191dd/doc/languages-frameworks/gnome.section.md?plain=1#L127)). The [lutris](https://github.com/NixOS/nixpkgs/blob/cab94ab46e676b5c6aaf98ad602d9b8ed14191dd/pkgs/applications/misc/lutris/default.nix#L98-L105) package seems to have incidentally already been doing this, which is what led me to try it as a solution.
