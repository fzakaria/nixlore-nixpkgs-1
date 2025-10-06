From: "jennydaman" <jennydaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanidm: unixd support v2 config
Date: Mon, 06 Oct 2025 03:30:38 +0000
Message-ID: <391080.c3369800114@nixpkgs.nixlore.dev>
In-Reply-To: <391080@nixpkgs.nixlore.dev>
References: <391080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391080#issuecomment-3369800114
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: `kanidm.map_group` requires `kanidm` to precede `files` in `/etc/nsswitch.conf`. ref: https://github.com/kanidm/kanidm/issues/3197#issuecomment-2467095875

This is a little awkward because the NixOS module _always_ prepends `files`.

https://github.com/NixOS/nixpkgs/blob/3bcc93c5f7a4b30335d31f21e2f1281cba68c318/nixos/modules/config/nsswitch.nix#L34

https://github.com/NixOS/nixpkgs/blob/3bcc93c5f7a4b30335d31f21e2f1281cba68c318/nixos/modules/config/nsswitch.nix#L140

This can be worked around using `lib.mkForce`

```nix
{ lib, ...}:
{
  system.nssDatabases.group = lib.mkForce ["kanidm" "files" "[success=merge]" "systemd"];
}
```
