From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi-daemon: add dependency to ensure `/run/avahi-daemon` is created before socket activation
Date: Tue, 17 Jun 2025 21:19:59 +0000
Message-ID: <417635.c2981868272@nixpkgs.nixlore.dev>
In-Reply-To: <417635@nixpkgs.nixlore.dev>
References: <417635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417635#issuecomment-2981868272
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not use RuntimeDirectory= instead of tmpfiles? The former is inherently tied to the service lifetime, which generally seem like a better option to me.

`RuntimeDirectory=` for `avahi-daemon.service` would not take effect because `avahi-daemon.socket` would create `/run/avahi-daemon` owned by `root`, which prevents `RuntimeDirectory=` owned by `avahi`.

If we delete `tmpfiles` settings and set `RuntimeDirectory=` for `avahi-daemon.service` instead, it would fail because `/run/avahi-daemon` owned by `root` would be created by `avahi-daemon.socket`, given that `avahi-daemon.socket` runs before `avahi-daemon.service`. However, if we create `/run/avahi-daemon` owned by `avahi` via `tmpfiles` settings and let `avahi-daemon.socket` run after `systemd-tmpfiles-setup.service`, then `avahi-daemon.socket` would not create `/run/avahi-daemon` owned by `root`.

We don't want `avahi-daemon.socket` to create `/run/avahi-daemon` owned by `root`.
