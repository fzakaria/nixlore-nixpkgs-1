From: "einetuer" <einetuer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: add support for --private-users
Date: Wed, 05 Feb 2025 22:49:09 +0000
Message-ID: <362210.c2638210720@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210#issuecomment-2638210720
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and works like a charm. I've been looking for this, thanks for implementing it!

However I've noticed an issue if `privateUsers` is used in combination with `privateNetwork`. It seems the container then tries to `mknod /dev/net/tun`, which only works if `enableTun` is also set. https://github.com/systemd/systemd/issues/34243 seems related and their issue also was that they didnt allow the device. systemd's template unit file just always allows access to `/dev/net/tun`.
