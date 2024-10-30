From: "ixhbinphoenix" <ixhbinphoenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ntfy-sh: Add options for secrets files
Date: Wed, 30 Oct 2024 21:04:56 +0000
Message-ID: <352461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352461
X-GitHub-Login: ixhbinphoenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The ntfy server has a few secrets inside it's configuration that are set as string values, for example the `smtp-sender-pass` and the `web-push-private-key`. For my setup tho, and every other setup that uses either sops-nix or agenix, secrets are stored in encrypted files that are decrypted only at runtime, making it impossible to declaratively set them at build time. To work around this, some services have options to set a file path to a secret, which is then read and injected at runtime through the preStart script of the systemd service. An example of this is [forgejo on 24.05](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/misc/forgejo.nix#L551) with the database.passwordFile (they switched their method on unstable).

It would help me, and hopefully many others, greatly to see such options implemented for ntfy's secrets.
I could probably do this myself, but i'm not familiar with the nixpkgs contribution process yet and would probably need some assistance.

## Notify maintainers
@arjan-s @fpletz 

## Technical details
```
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241025.18536bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/wb6agba4kfsxpbnb5hzlq58vkjzvbsk6-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352461
