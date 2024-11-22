From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Renovate service restart loop
Date: Fri, 22 Nov 2024 09:19:53 +0000
Message-ID: <358028.c2493293029@nixpkgs.nixlore.dev>
In-Reply-To: <358028@nixpkgs.nixlore.dev>
References: <358028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358028#issuecomment-2493293029
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there has been a discussion in #334557 about `Type=oneshot`. It has been set to simple, because otherwise nixos-rebuild blocks if renovate is running at the same time. Adding an option to turn off restart would be an idea.
You can also add rate limits to renovate's systemd unit using [StartLimitIntervalSec and StartLimitBurst](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#StartLimitIntervalSec=interval)
