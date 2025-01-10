From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not a Btrfs subvolume. It's a Bind Mount. nixos-generate-config.pl gets it wrong.
Date: Fri, 10 Jan 2025 20:07:55 +0000
Message-ID: <372559.c2583933721@nixpkgs.nixlore.dev>
In-Reply-To: <372559@nixpkgs.nixlore.dev>
References: <372559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372559#issuecomment-2583933721
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you manually bind mount /nix or /boot in the installer? If so, why?

The main issue here isn't so much to do with the specific mounts, but rather that *any* bind mount you'd like to configure cannot come from a btrfs source, or else `nixos-generate-config` is going to get something wrong. It'll either yell that it isn't a (sub)volume, or it'll create a bad bind mount if it's actually incidentally a bind mount.

TL;DR: We're not really handling bind mounts right here at all.
