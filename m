From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion about the use of `sudo` and `--use-remote-sudo` with `nixos-rebuild` (`switch`)
Date: Tue, 16 Dec 2025 12:38:02 +0000
Message-ID: <381814.c3660331079@nixpkgs.nixlore.dev>
In-Reply-To: <381814@nixpkgs.nixlore.dev>
References: <381814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381814#issuecomment-3660331079
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys, for months I have been SUCCESSFULLY updating a remote server with:

```sh
nixos-rebuild --flake './src/media#server' --target-host systemuser@192.168.1.151 --use-remote-sudo boot
```

Today this command stopped working actually with a warning and error:

```
nixos-rebuild: warning: --use-remote-sudo is deprecated, use --sudo instead
building the system configuration...
copying 0 paths...
sudo: a terminal is required to read the password; either use ssh's -t option or configure an askpass helper
sudo: a password is required
error: while running command with remote sudo, did you forget to use --ask-sudo-password?
Command 'ssh -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.xxs8nwgy/ssh-%n -o ControlPersist=60 wookie@192.168.1.151 -- sudo nix-env -p /nix/var/nix/profiles/system --set /nix/store/m8jj9jmzf1fzc9mxvq2d6imhviyfzry8-nixos-system-server-25.11.20251215.c8cfcd6' returned non-zero exit status 1.
```

It is not prompting for password at all. I saw on the logs `did you forget to use --ask-sudo-password` and then I added this into:

```sh
nixos-rebuild --flake './src/media#server' --target-host systemuser@192.168.1.151 --use-remote-sudo --ask-sudo-password boot

# result
/run/current-system/sw/bin/nixos-rebuild: unknown option `--ask-sudo-password'
```

Then I tried replacing `--use-remote-sudo` with `--sudo`:

```sh
nixos-rebuild --flake './src/media#server' --target-host systemuser@192.168.1.151 --sudo boot

# result
/run/current-system/sw/bin/nixos-rebuild: unknown option `--sudo'
```

I am very surprised both options mentioned do not exist and I am blocked from upgrading.

I actually also tried:

```sh
sudo nixos-rebuild --flake './src/media#server' --target-host systemuser@192.168.1.151 boot

# result
systemuser@192.168.1.151: Permission denied (publickey,keyboard-interactive).
error: failed to start SSH connection to '192.168.1.151'
Command 'nix-copy-closure --to systemuser@192.168.1.151 /nix/store/m8jj9jmzf1fzc9mxvq2d6imhviyfzry8-nixos-system-server-25.11.20251215.c8cfcd6' returned non-zero exit status 1
```

Any idea what is wrong or what I could do?
