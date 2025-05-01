From: "Petemir" <Petemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-sync-server: unit failed to start while creating SYNC_BASE
Date: Thu, 01 May 2025 07:18:55 +0000
Message-ID: <402771.c2844242815@nixpkgs.nixlore.dev>
In-Reply-To: <402771@nixpkgs.nixlore.dev>
References: <402771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402771#issuecomment-2844242815
X-GitHub-Login: Petemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for replying

> > funnily enough, it suggests "/home/anki/data" as an alternative
> 
> I can't find this string, the default is %S/%N (so e.g. `/var/lib/anki-sync-server` directory), which is created with proper permissions as the default StateDirectory. Where did you get that suggestion?

That's on the [linked markdown file](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/misc/anki-sync-server.md). It says:

> By default, synced data are stored in /var/lib/anki-sync-server/ankiuser. You can change the directory by using services.anki-sync-server.baseDirectory
>
> ```
> {
>   services.anki-sync-server.baseDirectory = "/home/anki/data";
> }
> ```


> Anyway, I don't have time to experiment with this further, patches welcome if you want to try.

Totally get it! I just flagged this because I didn't know it was the expected behaviour; I have other modules which are able to put files on my directory (e.g. the mysqlBackup option from mariaDB, although it does create a systemd service with my user). I never touched Nix language outside of the (basic) configuration, but I may take a look in the future. In any case, I think that the md could be modified, happy to do it if needed. 

Thus, feel free to close in the meantime. Thanks!
