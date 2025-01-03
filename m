From: "NikOverflow" <NikOverflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild with --use-remote-sudo flag and allowed users for nix daemon set to root doesn't work
Date: Fri, 03 Jan 2025 13:49:28 +0000
Message-ID: <370607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370607
X-GitHub-Login: NikOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If i try to use this:
```
NIX_SSHOPTS="-A" nixos-rebuild switch --flake ".#..." --use-remote-sudo --target-host "elliot@..."
```
with the following nix config setup:
```nix
nix.settings = {
    allowed-users = ["root"];
    trusted-users = ["root"];
};
```
i get the following output:
```
The authenticity of host '192.168.122.175 (192.168.122.175)' can't be established.
ED25519 key fingerprint is SHA256:B0DwmhJvvFi0AuZHf15KyBWYb/p+97ar8WDVqSIPxac.
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added '192.168.122.175' (ED25519) to the list of known hosts.
error: cannot open connection to remote store 'daemon': error: reading from file: Connection reset by peer
error: unexpected end-of-file
```
The important lines are the last two.

### Steps to reproduce
- Setup a NixOS system with the nix settings i use above
- try the nixos-rebuild command above

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370607
