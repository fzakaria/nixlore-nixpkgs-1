From: "sleepy-nols" <sleepy-nols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-machine-learning: huggingface-hub permissions error
Date: Tue, 24 Jun 2025 17:58:46 +0000
Message-ID: <418799.c3001405179@nixpkgs.nixlore.dev>
In-Reply-To: <418799@nixpkgs.nixlore.dev>
References: <418799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418799#issuecomment-3001405179
X-GitHub-Login: sleepy-nols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, seems like the default cache dir in the module is `/var/cache/immich` which even got created and initialized. I guess that something in immich is falling back to its default ,`~/.cache`?
https://github.com/NixOS/nixpkgs/blob/9b1ffb04863f2c0127eefa06f696b2378e16e1da/nixos/modules/services/web-apps/immich.nix#L326

```
[root@nixos:~]# ll /var/cache/immich
total 18
drwxrw-rw- 3 immich immich 3 Jun 21 03:25 clip
drwxrw-rw- 3 immich immich 3 Jun 21 03:25 facial-recognition
```
