From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Sun, 24 Mar 2024 12:06:00 +0000
Message-ID: <296950.c2016787408@nixpkgs.nixlore.dev>
In-Reply-To: <296950@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#issuecomment-2016787408
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I've already made a PR for upstream fixing it and it has been merged. But it will only be there in the next version. Unless we write our own patches or decide to package something that is not a release according to upstream.

Usually we use `fetchpatch` utility for picking patches around the Internet.
But this will not be needed,  as I will explain below.

> 
> Edit: However it also has `TryExec` at least, so it simply does not show up. I think not having a desktop file is acceptable?

I believe that in this case is acceptable, since the package is just a library to be plugged in at runtime by VLC executable. The VLC is the "main program" in this case.

That being said, just `rm -r` this in the `postFixup`.

> 
> This package also does not have a desktop icon on Fedora. If we decided to add a patch for it, then I would like an option to disable creating a desktop file for it. It is simply a plugin after all, and I have set up my VLC to automatically have it as a plugin regardless.

I would remove the file completely, since it is not useful for us.
As I said, the loading of this bittorrent plugin is controlled by VLC, then the desktop file is meant to be referenced by VLC instead.
