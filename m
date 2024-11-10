From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warning if packages --upgrade cannot happen for the current nixOS version / channel
Date: Sun, 10 Nov 2024 21:13:45 +0000
Message-ID: <355018.c2466920117@nixpkgs.nixlore.dev>
In-Reply-To: <355018@nixpkgs.nixlore.dev>
References: <355018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355018#issuecomment-2466920117
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing NixOS-specific that makes that warning, it's a feature of systemd. It just compares [`SUPPORT_END` from `/etc/os-release`](https://github.com/NixOS/nixpkgs/blob/205fd4226592cc83fd4c0885a3e4c9c400efabb5/nixos/modules/misc/version.nix#L30) with current date and shows that warning.

The current nixos-rebuild is already a mess and it's better to not make it worse. The [nixos-rebuild-ng](https://github.com/NixOS/nixpkgs/pull/354029) could probably add a similar logic.

Though if this feature implemented like that it could lead to a confusing situation, e.g. a system runs outdated release and user added a fresh channel but the `nixos-rebuild` would still spit out the warning.
