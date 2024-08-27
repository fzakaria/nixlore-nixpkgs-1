From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Tue, 27 Aug 2024 01:20:13 +0000
Message-ID: <337109.c2311387539@nixpkgs.nixlore.dev>
In-Reply-To: <337109@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#issuecomment-2311387539
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is the uid and gid okay? I wasn't sure if there's a way to generate it dynamically.
> 
> See https://github.com/NixOS/rfcs/blob/62d1245ec1eae275edb996229585637035c02538/rfcs/0052-dynamic-ids.md#using-ids-dynamically-allocated-by-nixos
> 
> > But I installed this to test it on my desktop and I was never prompted once to agree to it.
> 
> You need to run your module on a fresh machine. A NixOS test would actually be great way to make sure it works.
> 
> > even if we added an assert the eula would still show up. It's not like with minecraft where you could write `true` to a file and have it be accepted I believe.
> 
> Why not? Adding this to the `qBittorrent.conf` works just fine:
> 
> ```
> [LegalNotice]
> Accepted=true
> ```
> 
> It's exactly what the module I linked does.
> 
> > @NixOS/nix-formatting The error log told me to ping you with errors.
> 
> The error log says this:
> 
> > Please go to the Nixpkgs root directory, run `nix-shell`, then: nixfmt 'nixos/modules/services/torrent/qbittorrent-nox.nix'

Hey I did some testing on this idea and it's insanely buggy and hard to get working correctly. I'm likely going to remove the ability to add settings. There's also no docs explaining the options, so it leads me to believe that the qbittorrent team views this as an internal config file. Which means they will change how data is structured without warning which would mean all settings set by us would no longer work and there's no declarative way to really stop this.
