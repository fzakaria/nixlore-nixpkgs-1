From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Fri, 06 Sep 2024 15:43:09 +0000
Message-ID: <338181.c2334340073@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-2334340073
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not convinced this is a good idea. This has the potential to significantly delay boot, as deleting everything in `/tmp` can be a slow process.

There have been discussions about switching `/tmp` to a tmpfs by default, but this also isn't a suitable default (yet) because nix builds take place in `/tmp`. IMO the right thing to do here is have `nix-daemon` use `/var/tmp` and enable `/tmp` on tmpfs by default. This is fairly typical on other distros, and `man file-hierarchy` has this to say about `/var/tmp`:

> /var/tmp
>
> The place for larger and persistent temporary files. In contrast to /tmp/, this directory is usually mounted from a persistent physical file system and can thus accept larger files. (Use /tmp/ for small ephemeral files.)

Really, Nix itself should change its default tmp location to `/var/tmp`, rather than nixos setting `TMPDIR` on the daemon service, so that it works correctly when the daemon isn't used (e.g. default when building as root). But setting its `TMPDIR` is something we can do if that can't be done.
