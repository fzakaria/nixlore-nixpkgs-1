From: "Triton171" <Triton171@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Thu, 04 Jan 2024 22:13:47 +0000
Message-ID: <278704.c1877831242@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#issuecomment-1877831242
X-GitHub-Login: Triton171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My 2 cents would be to create a nextcloud-backup.nix and extend the NextCloud module from there so that the maintenance of the backupping system is not pushed to the existing NextCloud maintainers.

That seems like a good idea, especially considering that the nextcloud module is already quite complex. Should I also add myself as a maintainer for the `nextcloud-backup` module, so that I get pinged on issues? I noticed that the nextcloud module doesn't set the `meta.maintainers` attribute.

> For the testing, I think there should be something that checks for the availability of the backup option.

Do you mean checking that `services.nextcloud.backupScript` is set by default to the script? The integration tests already check that `nextcloud-backup` and `nextcloud-restore` are available in the system path.

> /var/lib/redis-nextcloud might also need backup, independently of cfg.config.dbtype. Nextcloud pulls in redis with e.g. services.nextcloud.configureRedis = true.

Since redis is just used for caching, I don't think we need to back it up and the cache will simply be rebuilt after restoring the instance (the official docs also don't mention this).
