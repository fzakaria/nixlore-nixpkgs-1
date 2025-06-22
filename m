From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: `--build-host` and `--target-host`
Date: Sun, 22 Jun 2025 13:05:56 +0000
Message-ID: <418868.c2994205414@nixpkgs.nixlore.dev>
In-Reply-To: <418868@nixpkgs.nixlore.dev>
References: <418868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418868#issuecomment-2994205414
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now getting a different error (both cases use freshly git-cloned nix configs in /tmp):
- on the remote machine i can build and switch this same configuration successfully
- on local machine using --build-host and --target-host, getting this error
```sh
❯ nixos-rebuild-ng switch --flake .#vmcloud-server --target-host root@MYIP --build-host root@MYIP --show-trace
building the system configuration...
copying 0 paths...
error: your NixOS configuration path seems to be missing essential files.
To avoid corrupting your current NixOS installation, the activation will abort.

This could be caused by Nix bug: https://github.com/NixOS/nix/issues/13367.
This is the evaluated NixOS configuration path: /nix/store/91f1vyhys9c2ywn2ak311pjiq6rxvkzj-nixos-system-vmcloud-server-25.11.20250619.08f2208.
Change the directory to somewhere else (e.g., `cd $HOME`) before trying again.

If you think this is a mistake, you can set the environment variable
NIXOS_REBUILD_I_UNDERSTAND_THE_CONSEQUENCES_PLEASE_BREAK_MY_SYSTEM to 1
and re-run the command to continue.
Please open an issue if this is the case.
```
