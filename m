From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: remove default db definition from generated config
Date: Thu, 19 Dec 2024 01:32:16 +0000
Message-ID: <366042.c2552589065@nixpkgs.nixlore.dev>
In-Reply-To: <366042@nixpkgs.nixlore.dev>
References: <366042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366042#issuecomment-2552589065
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The soju documentation states that if no "db" option is specified, soju opens an sqlite database in `./soju.db`: https://codeberg.org/emersion/soju/src/commit/a30cda74061414b7d829a41eff7b47ee2e5560c3/doc/soju.1.scd#L139
I think we might be better off not generating the database config at all, then the config switch is also not needed. The only change we might need is to set `WorkingDirectory` to `${stateDir}` in the systemd service config. What do you think?
