From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL hardening option invalid when `dataDir` is set to `/var/lib/postgresql`
Date: Wed, 08 Jan 2025 15:02:53 +0000
Message-ID: <371680.c2577891328@nixpkgs.nixlore.dev>
In-Reply-To: <371680@nixpkgs.nixlore.dev>
References: <371680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371680#issuecomment-2577891328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, we are only configuring the `StateDirectory` when you are keeping the default, otherwise we expect you to provide your own data directory. This falls short, when you are using `/var/lib/postgresql`, because we don't configure `ReadWritePaths` for it. But that check is not sensible at all, since it should be the `else` case to the default check below.
