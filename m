From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-sync-server: unit failed to start while creating SYNC_BASE
Date: Thu, 01 May 2025 02:42:37 +0000
Message-ID: <402771.c2843956731@nixpkgs.nixlore.dev>
In-Reply-To: <402771@nixpkgs.nixlore.dev>
References: <402771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402771#issuecomment-2843956731
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`baseDirectory` is just passed as an environment variable to anki, which itself runs with `DynamicUser = true` so definitely cannot mess in your home.
Even if you pre-create it, the dynamic user would need to be able to read all the way up to it (e.g. /home/youruser and /home/youruser/data) as well as directory being writable by all (given you can't chown it to a dynamic user beforehand)

> funnily enough, it suggests "/home/anki/data" as an alternative

I can't find this string, the default is %S/%N (so e.g. `/var/lib/anki-sync-server` directory), which is created with proper permissions as the default StateDirectory.
Where did you get that suggestion?


I'm not sure why we've exposed this as a variable, as it is I agree it's not practical to change the default value.
If we support changing it we'd need to set it as StateDirectory or something like that (not sure if systemd would allow using a path in someone's home for it), would need experimenting...
(Alternatively it might be possible to run something in ExecPre as root before the service starts to set it up, but that'd break my setup with confinement (no shell available) so I'd rather avoid this :P even if I guess I can still just override the prestart hook...)


Anyway, I don't have time to experiment with this further, patches welcome if you want to try.
