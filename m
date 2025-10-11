From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: molly-guard does not intercept reboot/shutdown/halt/....
Date: Sat, 11 Oct 2025 17:45:33 +0000
Message-ID: <356218.c3393540147@nixpkgs.nixlore.dev>
In-Reply-To: <356218@nixpkgs.nixlore.dev>
References: <356218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356218#issuecomment-3393540147
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: `molly-guard` is working for me @25.05 with this simple(/simplified) config

```nix
environment.systemPackages = [ pkgs.molly-guard ];
services.openssh.enable = true;
```

```bash
me@local # ssh me@host

me@host # reboot && exit
W: molly-guard: SSH session detected!
Please type in hostname of the machine to reboot: wronghost
Good thing I asked; I wont reboot host ...
W: aborting reboot due to 30-query-hostname exiting with code 1.

me@host # reboot && exit
W: molly-guard: SSH session detected!
Please type in hostname of the machine to reboot: host
Call to Reboot failed: Interactive authentication required.

me@host # sudo reboot && exit
W: molly-guard: SSH session detected!
Please type in hostname of the machine to reboot: host

Broadcast message from root@host on pts/1 (Sat 2025-10-11 18:13:01 UTC):

The system will reboot now!

Connection to host closed by remote host.
Connection to host closed.

me@local # 
```
