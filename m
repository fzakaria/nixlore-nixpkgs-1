From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Sun, 22 Oct 2023 11:36:42 +0000
Message-ID: <262686.c1774070011@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1774070011
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you pass the `--wait --collect --tty` flags and post the output of the TTY to check the logs? Because without `-E PATH` it doesn't work for me because my configuration is Flake based and it compains the lack of `git`.

I can only reproduce it without the --tty flag. Here's the logs
```
❯ systemd-run --user --wait --collect --tty --same-dir nixos-rebuild --flake .#az --target-host deploy@az.rvf6.com --use-remote-sudo switch
Running as unit: run-u114.service
Press ^] three times within 1s to disconnect TTY.
building the system configuration...
error: can not save history
warning-path: Unable to locate data directory derived from $HOME: '/var/empty/.local/share/fish'.
warning-path: The error was 'Operation not permitted'.
warning-path: Please set $HOME to a directory where you have write access.

error: can not save universal variables or functions
warning-path: Unable to locate config directory derived from $HOME: '/var/empty/.config/fish'.
warning-path: The error was 'Operation not permitted'.
warning-path: Please set $HOME to a directory where you have write access.

copying 0 paths...
error: can not save history
warning-path: Unable to locate data directory derived from $HOME: '/var/empty/.local/share/fish'.
warning-path: The error was 'Operation not permitted'.
warning-path: Please set $HOME to a directory where you have write access.

error: can not save universal variables or functions
warning-path: Unable to locate config directory derived from $HOME: '/var/empty/.config/fish'.
warning-path: The error was 'Operation not permitted'.
warning-path: Please set $HOME to a directory where you have write access.

error: can not save history
warning-path: Unable to locate data directory derived from $HOME: '/var/empty/.local/share/fish'.
warning-path: The error was 'Operation not permitted'.
warning-path: Please set $HOME to a directory where you have write access.

error: can not save universal variables or functions
warning-path: Unable to locate config directory derived from $HOME: '/var/empty/.config/fish'.
warning-path: The error was 'Operation not permitted'.
warning-path: Please set $HOME to a directory where you have write access.

activating the configuration...
sops-install-secrets: Imported /persist/etc/ssh/ssh_host_ed25519_key as age key with fingerprint age1tpln8534w0ttdp7sd7tf3zeyr3m4w707dakt8kgm8j8c9r0vhyjqhae023
setting up /etc...
sops-install-secrets: Imported /persist/etc/ssh/ssh_host_ed25519_key as age key with fingerprint age1tpln8534w0ttdp7sd7tf3zeyr3m4w707dakt8kgm8j8c9r0vhyjqhae023
reloading user units for deploy...
reloading user units for rvfg...
setting up tmpfiles
Finished with result: success
Main processes terminated with: code=exited/status=0
Service runtime: 11.466s
CPU time consumed: 328ms
❯ systemd-run --user --wait --collect --same-dir nixos-rebuild --flake .#az --target-host deploy@az.rvf6.com --use-remote-sudo switch
Running as unit: run-u115.service

❯ journalctl --user -u run-u115.service -n 1000 -f
Oct 22 19:34:57 xiaoxin systemd[1659]: Started /run/current-system/sw/bin/nixos-rebuild --flake .#az --target-host deploy@az.rvf6.com --use-remote-sudo switch.
Oct 22 19:34:57 xiaoxin nixos-rebuild[405923]: building the system configuration...
Oct 22 19:35:01 xiaoxin nixos-rebuild[405969]: error: can not save history
Oct 22 19:35:01 xiaoxin nixos-rebuild[405969]: warning-path: Unable to locate data directory derived from $HOME: '/var/empty/.local/share/fish'.
Oct 22 19:35:01 xiaoxin nixos-rebuild[405969]: warning-path: The error was 'Operation not permitted'.
Oct 22 19:35:01 xiaoxin nixos-rebuild[405969]: warning-path: Please set $HOME to a directory where you have write access.
Oct 22 19:35:01 xiaoxin nixos-rebuild[405969]: error: can not save universal variables or functions
Oct 22 19:35:01 xiaoxin nixos-rebuild[405969]: warning-path: Unable to locate config directory derived from $HOME: '/var/empty/.config/fish'.
Oct 22 19:35:01 xiaoxin nixos-rebuild[405969]: warning-path: The error was 'Operation not permitted'.
Oct 22 19:35:01 xiaoxin nixos-rebuild[405969]: warning-path: Please set $HOME to a directory where you have write access.
Oct 22 19:35:01 xiaoxin nixos-rebuild[405953]: copying 0 paths...
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: error: can not save history
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: Unable to locate data directory derived from $HOME: '/var/empty/.local/share/fish'.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: The error was 'Operation not permitted'.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: Please set $HOME to a directory where you have write access.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: error: can not save universal variables or functions
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: Unable to locate config directory derived from $HOME: '/var/empty/.config/fish'.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: The error was 'Operation not permitted'.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: Please set $HOME to a directory where you have write access.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: error: can not save history
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: Unable to locate data directory derived from $HOME: '/var/empty/.local/share/fish'.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: The error was 'Operation not permitted'.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: Please set $HOME to a directory where you have write access.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: error: can not save universal variables or functions
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: Unable to locate config directory derived from $HOME: '/var/empty/.config/fish'.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: The error was 'Operation not permitted'.
Oct 22 19:35:02 xiaoxin nixos-rebuild[405969]: warning-path: Please set $HOME to a directory where you have write access.
```

The second command without `--tty` flag hangs. But on the remote machine switch-to-configuration runs successfully and only systemd-run process hangs.
