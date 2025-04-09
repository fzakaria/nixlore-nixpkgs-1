From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Wed, 09 Apr 2025 15:16:57 +0000
Message-ID: <397333.c2790084998@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-2790084998
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so couple things:

* meson already sets `prefix` in its setup hook, there's no need to set it manually
* upstream actually has a bug in their code where they don't properly respect the `prefix` in some spots: https://github.com/mpv-player/mpv/blob/43ce03c519f6ca7e61c73616d4aa10ecb4a380d2/meson.build#L1790-L1807

So it should be filed as an upstream issue to actually respect that `prefix`.

EDIT: even with adding in the `join_paths`, [it seems the `prefix` gets dropped](https://mesonbuild.com/Reference-manual_functions.html#join_paths):

> If any one of the individual segments is an absolute path, all segments before it are dropped. That means that `join_paths('foo', '/bar')` returns `/bar`.

So it seems we should use `etc` not `/etc`.
