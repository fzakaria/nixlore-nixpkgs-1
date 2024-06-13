From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: allow writing to the data directory
Date: Thu, 13 Jun 2024 15:28:49 +0000
Message-ID: <309969.c2166009830@nixpkgs.nixlore.dev>
In-Reply-To: <309969@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969#issuecomment-2166009830
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Maybe I would also add an assertion that if `data_dir != /var/lib/mealie`, then the user must exist. Something like
```environment.DATA_DIR != /var/lib/mealie -> config.users.users ? ${cfg.user}```
