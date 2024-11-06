From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silverbullet crashes after restarting the service
Date: Wed, 06 Nov 2024 16:16:23 +0000
Message-ID: <354003.c2460211303@nixpkgs.nixlore.dev>
In-Reply-To: <354003@nixpkgs.nixlore.dev>
References: <354003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354003#issuecomment-2460211303
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the detailed report =)
It seems to be an issue with upstream not supporting deno2 yet.

https://github.com/NixOS/nixpkgs/pull/347484

This commit still has `deno_1` package: https://github.com/NixOS/nixpkgs/pull/347484/commits/dfce2bc3a71cc1a26ea9c184b1827b85b46f464c
If I replace `deno` for `deno_1` at `pkgs/by-name/si/silverbullet/package.nix` to pin deno 1.46.x it works, with deno 2.x it fails (after the first run has created the database):

```
mkdir -p /tmp/test
SB_USER=test SB_AUTH_TOKEN=user:1234 ./result/bin/silverbullet --hostname 127.0.0.1 /tmp/test
```
