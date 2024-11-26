From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/darkhttpd: change listening address default to ::1
Date: Tue, 26 Nov 2024 11:04:52 +0000
Message-ID: <353402.c2500316685@nixpkgs.nixlore.dev>
In-Reply-To: <353402@nixpkgs.nixlore.dev>
References: <353402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353402#issuecomment-2500316685
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden @SuperSandro2000 Oh I completely forgot about machines without IPv6. In such a case I don't think we should detect IPv6 status by the `config.networking.enableIPv6` option. It's good for setting defaults, but not for deciding the flag `--ipv6` as it makes the binary crash in case you disable IPv6 via other means (I can think of toggling some systemd options for this unit only).

I therefore propose to add another config options for darkhttpd to decide whether to enable IPv6 support. It would default to `config.networking.enableIPv6` and control the other stuff discussed here
