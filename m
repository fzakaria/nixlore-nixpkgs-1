From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Wed, 09 Apr 2025 20:39:05 +0000
Message-ID: <397333.c2790946639@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-2790946639
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: even with adding in the `join_paths`, [it seems the `prefix` gets dropped](https://mesonbuild.com/Reference-manual_functions.html#join_paths):
> 
> > If any one of the individual segments is an absolute path, all segments before it are dropped. That means that `join_paths('foo', '/bar')` returns `/bar`.
> 
> So it seems we should use `etc` not `/etc`.

That's what happens now and that's the problem, ["etc" is the default value for sysconfdir](https://mesonbuild.com/Builtin-options.html#directories). Currently the absolute sysconfdir is $out/etc, and this causes mpv to not read files from /etc.
