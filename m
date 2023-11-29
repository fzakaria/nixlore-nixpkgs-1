From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: Fix build on darwin
Date: Wed, 29 Nov 2023 03:34:37 +0000
Message-ID: <270631.c1831162623@nixpkgs.nixlore.dev>
In-Reply-To: <270631@nixpkgs.nixlore.dev>
References: <270631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270631#issuecomment-1831162623
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `.so` extension is correct in this case.

I guess the stdenv bump in darwin causes the problem.

```
# zsh-fzf-tab build fine in ec750fd01963ab6b20ee1f0cb488754e8036d89d
$ nix develop github:NixOS/nixpkgs/ec750fd01963ab6b20ee1f0cb488754e8036d89d#zsh-fzf-tab
bash-5.2$ which clang
/nix/store/sa6hywsm1mqfyd1xakyzv4ljjsb3hawh-clang-wrapper-11.1.0/bin/clang
```

```
# zsh-fzf-tab fails in 3f21a22b5aafefa1845dec6f4a378a8f53d8681c
$ nix develop github:NixOS/nixpkgs/3f21a22b5aafefa1845dec6f4a378a8f53d8681c#zsh-fzf-tab
bash-5.2$ which clang
/nix/store/3fpl3hs6ii820yxp0rbafx5phnmj8ng7-clang-wrapper-16.0.6/bin/clang
```
