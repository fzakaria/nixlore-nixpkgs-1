From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Sun, 22 Oct 2023 11:17:52 +0000
Message-ID: <262686.c1774066146@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1774066146
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works fine to me:

```
$ systemd-run -E PATH --user --same-dir --wait --collect --tty nix run nixpkgs#nixos-rebuild -- --flake .#zachune-nixos --target-host root@zachune-nixos-uk switch                                                                                                                      12:12:37
Running as unit: run-u875.service
Press ^] three times within 1s to disconnect TTY.
building the system configuration...
copying 0 paths...
updating GRUB 2 menu...
activating the configuration...
showing changes compared to /run/current-system...
setting up /etc...
reloading user units for root...
setting up tmpfiles
Finished with result: success
Main processes terminated with: code=exited/status=0
Service runtime: 7.118s
CPU time consumed: 360ms
```

@duament Can you pass the `--wait --collect --tty` flags and post the output of the TTY to check the logs? Because without `-E PATH` it doesn't work for me because my configuration is Flake based and it compains the lack of `git`.
