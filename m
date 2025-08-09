From: "afk-mario" <afk-mario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: Wrong flag used for admin-cli (Unknown command: "cli")
Date: Sat, 09 Aug 2025 18:41:53 +0000
Message-ID: <400512.c3172022844@nixpkgs.nixlore.dev>
In-Reply-To: <400512@nixpkgs.nixlore.dev>
References: <400512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400512#issuecomment-3172022844
X-GitHub-Login: afk-mario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying the same thing but I get the following error

```sh
DB_DATABASE_NAME=immich \
  DB_HOSTNAME=/run/postgresql/ \
  REDIS_SOCKET=/run/redis-immich/redis.sock \
  DB_USERNAME=immich \
  sudo -u immich \
  /nix/store/r1smm331j6crqs02mn986g06f7cpbggh-nodejs-22.17.0/bin/node \
  /nix/store/gk8vgvk2iigrmwbaj1bszczb1k46ykvx-immich-1.136.0/dist/main \
  immich-admin reset-admin-password

Error: getaddrinfo ENOTFOUND redis
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:dns:111:26) {
  errno: -3008,
  code: 'ENOTFOUND',
  syscall: 'getaddrinfo',
  hostname: 'redis'
}

Error: getaddrinfo ENOTFOUND database
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26) {
  errno: -3008,
  code: 'ENOTFOUND',
  syscall: 'getaddrinfo',
  hostname: 'database'
}
```
