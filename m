From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruffle_desktop doesn't properly get current time due to "deterministic" build feature
Date: Mon, 12 Feb 2024 23:18:59 +0000
Message-ID: <285887.c1939769264@nixpkgs.nixlore.dev>
In-Reply-To: <285887@nixpkgs.nixlore.dev>
References: <285887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285887#issuecomment-1939769264
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can separate the individual packages into their own derivations? Looks like there is a bit of [prior art with sshx](https://github.com/NixOS/nixpkgs/blob/897df4cc4d21cefc2b3b298fa75b5a1ab500ebd5/pkgs/tools/misc/sshx/default.nix#L20) here, and it looks like roughly what I'd expect. Not sure what to do for the main `ruffle` package though. Maybe `symlinkJoin` the derivations together?

There are already some binaries that maybe don't make much sense to include with the main ruffle build anyway, like the `ruffle_web_safari` binary that is just a stub outside of macOS, and `build_playerglobal`.

I'll try to find a bit of time to look into it now that we've got a newer build of ruffle merged, as it doesn't look too hard. However, I may be a bit busy for the next week or two.
