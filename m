From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-sync-server: unit failed to start while creating SYNC_BASE
Date: Thu, 01 May 2025 07:46:09 +0000
Message-ID: <402771.c2844271728@nixpkgs.nixlore.dev>
In-Reply-To: <402771@nixpkgs.nixlore.dev>
References: <402771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402771#issuecomment-2844271728
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's on the [linked markdown file](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/misc/anki-sync-server.md). It says:

woops...
Now I'm looking this all happened under my radar, I wasn't notified anywhere on this PR adding this setting:
https://github.com/NixOS/nixpkgs/pull/344724
... But looking at the nix I'm not actually the one listed as maintainer so I don't have anything to complain about 😁

So, let's cc involved folks: @telotortium @Mickael-Roger 

> I just flagged this because I didn't know it was the expected behaviour; I have other modules which are able to put files on my directory (e.g. the mysqlBackup option from mariaDB, although it does create a systemd service with my user)

If there is a directory configuration I'd say the expected behaviour is that it works ;) (even if, looking at the code, we argue that it "obviously cannot work"...) 
So, thank you for reporting this.

> In any case, I think that the md could be modified, happy to do it if needed.

I think either work (make the code create the directory automagically, or describe in the md what's needed to actually make it work (pre-create directory, override the server to use a static user...)
Given nobody has noticed in over half a year I'd say we can take a few weeks to explore possibilities first.

I'm not a fan of randomly chowning user directories at service start (e.g. what if I make a mistake and set `/home` as services.anki-sync-server.baseDirectory, should the service pre script chown everything recursively? What if a non-directory file already exists? What if...), so just documenting a proper way to use the setting might be the best way forward.

@Mickael-Roger must be using this since he added the setting, letting him describe how he uses it before moving further.
