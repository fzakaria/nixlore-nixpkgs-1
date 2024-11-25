From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iwd` does not follow `networking.usePredictableInterfaceNames` (aka `Namepolicy`)
Date: Mon, 25 Nov 2024 17:47:25 +0000
Message-ID: <353583.c2498665060@nixpkgs.nixlore.dev>
In-Reply-To: <353583@nixpkgs.nixlore.dev>
References: <353583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353583#issuecomment-2498665060
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `networking.wireless.iwd` module now installs the upstream-provided 80-iwd.link file, which sets the NamePolicy= for all wlan devices to "keep kernel", to avoid race conditions between iwd and networkd. If you don't want this, you can set `systemd.network.links."80-iwd" = lib.mkForce {}`.

[src: 21.05 release notes](https://github.com/NixOS/nixpkgs/blob/1b5d0bc/nixos/doc/manual/release-notes/rl-2105.section.md?plain=1#L71)

You can also do this(practically the same thing): `systemd.network.links."80-iwd".enable = false;`
