From: "olmokramer" <olmokramer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos-rebuild-ng: improve documentation
Date: Sun, 08 Dec 2024 20:58:35 +0000
Message-ID: <361750.c2526377553@nixpkgs.nixlore.dev>
In-Reply-To: <361750@nixpkgs.nixlore.dev>
References: <361750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361750#issuecomment-2526377553
X-GitHub-Login: olmokramer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use the `repl` subcommand on the latest `nixos-unstable` but am getting this error:
```
$ nixos-rebuild-ng repl --flake ".#<hostname>"
[Errno 2] No such file or directory: '/nix/store/j7j89bcny0panxiyjhli7w2282fmzvv3-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/repl.nix.template'
```
There's also a minor thing that confused me for a minute when using the `--ask-sudo-password` option in combination with `--target-host <host>`: sometimes activation fails restarting some services for whatever reason, but then the error message still suggests I forgot to pass the `--ask-sudo-password` flag:
```
$ nixos-rebuild-ng test --fast --ask-sudo-password --flake ".#<hostname>" --target-host <hostname>
[sudo] password for <hostname>:
building the system configuration...
warning: Git tree is dirty
copying 0 paths...
stopping the following units: <units>
NOT restarting the following changed units: <units>
activating the configuration...
setting up /etc...
restarting systemd...
reloading user units for olmo...
restarting sysinit-reactivation.target
reloading the following units: <units>
restarting the following units: <units>
error: while running command with remote sudo, did you forget to use --ask-sudo-password?
Command '['ssh', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.6hlzfe3a/ssh-%n', '-o', 'ControlPersist=60', '<hostname>', '--', 'sudo', '--prompt=', '--stdin', 'env', 'NIXOS_INSTALL_BOOTLOADER=0', '/nix/store/snyg1c90wj30jyg0dpaym1faih19j9cr-nixos-system-<hostname>-25.05.20241205.d0797a0/bin/switch-to-configuration', 'test']' returned non-zero exit status 255.
```
Other than that this seems to be working great already, thanks for your work :)
