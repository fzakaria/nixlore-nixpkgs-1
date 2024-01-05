From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Fri, 05 Jan 2024 07:23:17 +0000
Message-ID: <278704.c1878240046@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#issuecomment-1878240046
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > /var/lib/redis-nextcloud might also need backup, independently of cfg.config.dbtype. Nextcloud pulls in redis with e.g. services.nextcloud.configureRedis = true.
> 
> Since redis is just used for caching, I don't think we need to back it up and the cache will simply be rebuilt after restoring the instance (the official docs also don't mention this).

Maybe you're right. I was reading between the lines here (https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/files_locking_transactional.html), quoting:

> Memcached, the popular distributed memory caching system, is not suitable for the new file locking because it is not designed to store locks, and data can disappear from the cache at any time. Redis is a key-value store, and it guarantees that cached objects are available for as long as they are needed.
