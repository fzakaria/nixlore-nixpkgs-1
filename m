From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kea: Kea does not behave gracefully without networkd
Date: Tue, 04 Nov 2025 17:04:59 +0000
Message-ID: <396806.c3487090125@nixpkgs.nixlore.dev>
In-Reply-To: <396806@nixpkgs.nixlore.dev>
References: <396806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396806#issuecomment-3487090125
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also running into this. kea needs to be restarted after reboot because it fails to bind to my `br0` bridged interface.

It looks like the kea systemd unit is configured to both `Wants` and `After` network-online.target, so maybe network-online.target is not taking br0 into consideration?
