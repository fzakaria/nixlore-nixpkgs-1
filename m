From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Wed, 27 Mar 2024 14:29:33 +0000
Message-ID: <286140.r1963301661@nixpkgs.nixlore.dev>
In-Reply-To: <286140@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#pullrequestreview-1963301661
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I added some comments. In particular we're not allowed to just take a substring of the machine ID to derive the hostid.

One more change is needed: in the file `nixos/modules/system/boot/stage-2-init.sh` there is the following piece of code: `: >> /etc/machine-id`. This prints an error message during boot because the file is a symlink to the Nix store where it is read-only. I think the following code should fix this but I have not tested it.
```sh
# Ensure systemd doesn't try to populate /etc, by forcing its first-boot
# heuristic off. It doesn't matter what's in /etc/machine-id for this purpose,
# and systemd will immediately fill in the file when it starts, so just
# creating it is enough. This `: >>` pattern avoids forking.
# This path may already be a symlink created by the corresponding
# NixOS module in which case the file will be read-only.
# Without the condition an error message would be shown while booting.
if ! [ -e "/etc/machine-id" ]; then
    : >> /etc/machine-id
fi
```
