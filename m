From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-openwakeword terminated by signal SIGILL (Illegal instruction)
Date: Thu, 13 Feb 2025 17:25:55 +0000
Message-ID: <358973.c2657282971@nixpkgs.nixlore.dev>
In-Reply-To: <358973@nixpkgs.nixlore.dev>
References: <358973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358973#issuecomment-2657282971
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same problem with my N100:
```bash
Feb 13 18:22:07 nixos-server systemd[1]: Started Wyoming openWakeWord server.
Feb 13 18:22:09 nixos-server systemd[1]: wyoming-openwakeword.service: Main process exited, code=dumped, status=4/ILL
Feb 13 18:22:09 nixos-server systemd[1]: wyoming-openwakeword.service: Failed with result 'core-dump'.
```
using the following config:
```nix
services.wyoming.openwakeword = {
  enable = true;
  preloadModels = [ "ok_nabu" ];
  uri = "tcp://0.0.0.0:10400";
};
```
