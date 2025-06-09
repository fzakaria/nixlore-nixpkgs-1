From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: always include util-linux mount
Date: Mon, 09 Jun 2025 19:17:07 +0000
Message-ID: <414391.r2911069154@nixpkgs.nixlore.dev>
In-Reply-To: <414391@nixpkgs.nixlore.dev>
References: <414391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414391#pullrequestreview-2911069154
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just.... *always* use util-linux mount? It's arguably *always* good to delegate to the mount helper, and to support the `X-mount.*` options that only util-linux supports. The only concern is if that grows the size of the initrd by an intolerable amount but I strongly suspect it'll only be a few kilobytes so we should just do it.

And yea while we're at it we should just move the `mount.zfs` part into the ZFS module.
