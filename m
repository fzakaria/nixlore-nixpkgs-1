From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: Wrong flag used for admin-cli (Unknown command: "cli")
Date: Mon, 21 Apr 2025 11:37:36 +0000
Message-ID: <400512.c2818240211@nixpkgs.nixlore.dev>
In-Reply-To: <400512@nixpkgs.nixlore.dev>
References: <400512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400512#issuecomment-2818240211
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to `reset-admin-password` using

```shellsession
cd /nix/store/wdmqdh4i1hffis60s7q0h7lafbz7pnzk-immich-1.131.3

DB_DATABASE_NAME=immich \
  DB_HOSTNAME=/run/postgresql/ \
  REDIS_SOCKET=/run/redis-immich/redis.sock \
  DB_USERNAME=immich \
  sudo -u immich \
  /nix/store/5z0wi8qwah6y9cv3na0fgjzbk9ihh1pz-nodejs-22.14.0/bin/node \
  /nix/store/wdmqdh4i1hffis60s7q0h7lafbz7pnzk-immich-1.131.3/dist/main \
  immich-admin reset-admin-password
```
