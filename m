From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Tue, 20 May 2025 18:29:25 +0000
Message-ID: <407768.c2895429992@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2895429992
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also are you sure the toml file takes precedence? I'm fairly certain it's not supposed to. ENV should still override.

I took a look over it and that should be correct, but for whatever reason it wasn't working as it was previously with `systemd.services."kanidm".environment."KANIDM_DB_PATH" = "${dataDir}/db/kanidm.db";` - it somehow went back to `/var/lib/kanidm`. I verified it with `systemctl cat kanidm` as well, which gave
```
[Service]
Environment="KANIDM_DB_PATH=/persist/services/kanidm/db/kanidm.db"
```
Not sure why that's happening.
