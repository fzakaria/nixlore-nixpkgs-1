From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tzupdate: The option `systemd.timers.tzupdate.interval' does not exist
Date: Sun, 27 Apr 2025 07:38:18 +0000
Message-ID: <402016.c2833268312@nixpkgs.nixlore.dev>
In-Reply-To: <402016@nixpkgs.nixlore.dev>
References: <402016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402016#issuecomment-2833268312
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT the regression was introduced by commit a6c31c856b44058079de808793f762aca38dadca, which tries to set `systemd.timers.tzupdate.interval`. But that is [not a thing](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=systemd.timers.%3Cname%3E.interval), and wasn't in 24.11 either.

Update: Confirmed via `git bisect`.
