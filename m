From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] filebrowser: 2.23.0 -> 2.28.0, add service module
Date: Tue, 20 Feb 2024 21:21:47 +0000
Message-ID: <289750.c1955118897@nixpkgs.nixlore.dev>
In-Reply-To: <289750@nixpkgs.nixlore.dev>
References: <289750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289750#issuecomment-1955118897
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't done rigorous testing, and I'm not experienced enough to provide full review of a module, but it is working well for me and seems good overall.

Filebrowser's configuration has setting the host/port and socket under the same field, but that feels a bit weird IMO. Additionally, sockets typically (AFAIK) get put in `/run/service/service.sock` (`/run/filebrowser/filebrowser.sock`), however there are no permissions to this location unless

```
systemd.services.filebrowser.serviceConfig.RuntimeDirectory = "filebrowser";
```

Though, this directory would be useless if sockets are turned off. Maybe `services.filebrowser.useSocket` or similar, and then set host/port otherwise?

Also, I think `services.filebrowser.disableCommandRunner` would be more clear than `services.filebrowser.disableExec`, even if it doesn't match the CLI args.
