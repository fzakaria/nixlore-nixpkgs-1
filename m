From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: Wrong flag used for admin-cli (Unknown command: "cli")
Date: Fri, 15 Aug 2025 01:41:15 +0000
Message-ID: <400512.c3190373949@nixpkgs.nixlore.dev>
In-Reply-To: <400512@nixpkgs.nixlore.dev>
References: <400512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400512#issuecomment-3190373949
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Managed to make it work by changing the command to
> 
> sudo -u immich \
>   env DB_DATABASE_NAME=immich \
>   DB_USERNAME=immich \
>   DB_HOSTNAME=/run/postgresql/ \
>   DB_SOCKET=/run/postgresql/.s.PGSQL.5432 \
>   REDIS_SOCKET=/run/redis-immich/redis.sock \
>   /nix/store/r1smm331j6crqs02mn986g06f7cpbggh-nodejs-22.17.0/bin/node  \
>   /nix/store/gk8vgvk2iigrmwbaj1bszczb1k46ykvx-immich-1.136.0/dist/main \
>   immich-admin reset-admin-password
> Also had to add the `immich` user to the `redis-immich` temporarily because I was getting an error connecting to redis

Thanks! I was trying to figure this out.
You don't need to add the user `immich` to `redis-immich`. The error is will be there, but you can still type the new password and just ignore the redis database connection
