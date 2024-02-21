From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] filebrowser: 2.23.0 -> 2.28.0, add service module
Date: Wed, 21 Feb 2024 08:25:55 +0000
Message-ID: <289750.c1956121285@nixpkgs.nixlore.dev>
In-Reply-To: <289750@nixpkgs.nixlore.dev>
References: <289750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289750#issuecomment-1956121285
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't done rigorous testing, and I'm not experienced enough to provide full review of a module, but it is working well for me and seems good overall.

Thanks for the review! I'll happily discuss how to make this module better.

> 
> Filebrowser's configuration has setting the host/port and socket under the same field, but that feels a bit weird IMO. 

Well, while writing this I pondered over this quite a bit myself, since filebrowser itself takes a separate option for the socket. But most services take either a IP-address or a socket path for the address, since the type can be determined quite reliably anyway. 

Additionally, sockets typically (AFAIK) get put in `/run/service/service.sock` (`/run/filebrowser/filebrowser.sock`), however there are no permissions to this location unless

> 
> ```
> systemd.services.filebrowser.serviceConfig.RuntimeDirectory = "filebrowser";
> ```
> 
> Though, this directory would be useless if sockets are turned off. Maybe 
`services.filebrowser.useSocket` or similar, and then set host/port otherwise?

Most modules AFAIK just put it under `/run` directly anyway - and since we'll only have one file, I would avoid the extra directory too.
We could also do it how e.g. [`services.postgrey`](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/mail/postgrey.nix#L64) does it, although I'd name the option `address`. 
Such that one could do 
```nix
services.filebrowser.listenAddress = { address = "0.0.0.0"; port = 8080; }; # or
services.filebrowser.listenAddress = { socket = "/run/filebrowser.sock"; mode = "0666"; };
```

> 
> Also, I think `services.filebrowser.disableCommandRunner` would be more clear than `services.filebrowser.disableExec`, even if it doesn't match the CLI args.

Seems sensible. :+1: Personally I don't have a strong opionon on this tho.
