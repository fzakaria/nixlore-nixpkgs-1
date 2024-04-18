From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: Make static linking possible
Date: Thu, 18 Apr 2024 22:58:54 +0000
Message-ID: <304772.c2065456417@nixpkgs.nixlore.dev>
In-Reply-To: <304772@nixpkgs.nixlore.dev>
References: <304772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304772#issuecomment-2065456417
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c It took me a while to figure out what you meant, but no the path is different:

```
git checkout HEAD^
nix build .#icu && ls -l result
lrwxrwxrwx 1 syd users 54 Apr 19 00:57 result -> /nix/store/qwnmd1a9zxfjqgkhv3jyyf86r9jm4gsq-icu4c-73.2
git checkout icu-static
nix build .#icu && ls -l result                  131ms
lrwxrwxrwx 1 syd users 54 Apr 19 00:57 result -> /nix/store/c1m796by7343zg40d90qzr30lgc2k60f-icu4c-73.2
```

I'm guessing this has something to do with newlines in the `postInstall` hook.
