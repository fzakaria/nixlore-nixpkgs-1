From: "jdobonb" <jdobonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild switch` with root only access to the daemon system breaks due to the non properly working `--use-remote-sudo` flag
Date: Sun, 15 Jun 2025 15:56:15 +0000
Message-ID: <417006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417006
X-GitHub-Login: jdobonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the following Nix daemon configuration on the remote machine with NixOS:
```nix
nix.settings.trusted-users = ["root"]
nix.settings.allowed-users = ["root"]
```

The following commands will fail:
```bash
>  nixos-rebuild --target-host main@localhost switch --use-remote-sudo --flake .#dev
Enter passphrase for key '/home/kutu/.ssh/id_ed25519':
error: cannot open connection to remote store 'daemon': error: reading from file: Connection reset by peer
error: unexpected end-of-file
```

And if the config on the remote machine is changed to this:
```nix
nix.settings.trusted-users = ["root"]
nix.settings.allowed-users = ["@wheel"]
```

This command will fail when sending a new config:
```bash
> nixos-rebuild --target-host main@localhost --use-remote-sudo switch --flake .#dev
copying path '/nix/store/fa879dnnbar38rrqy6jhngfs1fc7p50m-nix.conf' to 'ssh://main@localhost'...
error: cannot add path '/nix/store/fa879dnnbar38rrqy6jhngfs1fc7p50m-nix.conf' because it lacks a signature by a trusted key
error: unexpected end-of-file
```

It looks like this is due not all commands be run with sudo as when it fails no password is asked to me (if `@wheel` has full access to the daemon the password is properly prompted).

Maybe #118655 is related.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417006
