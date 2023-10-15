From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "firefox: default to speech synthesis enabled"
Date: Sun, 15 Oct 2023 21:18:50 +0000
Message-ID: <261058.c1763506668@nixpkgs.nixlore.dev>
In-Reply-To: <261058@nixpkgs.nixlore.dev>
References: <261058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261058#issuecomment-1763506668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> option to avoid that small size

700 MB is nothing to sneeze at. I know friends which come for every NixOS update into their next hackspace because they only have a 16K DSL connection. NixOS is already a download bandwidth hungry distro and just like this adding more and more onto the problem is not helpful. 

---

But since people really really want to keep this, how about disabling mbrola voices by default?

With mbrola:

``` 
 ➜ nix build .#espeak-ng
 ➜ nix path-info -hS ./result
/nix/store/klj2hglk9vz35jrqvygcjns8j9zq4mwk-espeak-ng-1.51.1     772.0M
 ➜ nix build .#firefox
 ➜ nix path-info -hS ./result
/nix/store/j5l32v4kmjp7s35ygrzwaik4nh591064-firefox-118.0.1        1.7G
```

without mbrola:
```
 ➜ nix build .#espeak-ng
 ➜ nix path-info -hS ./result
/nix/store/lqm1l361bh2ym8dkkhx5x049nnygb9pk-espeak-ng-1.51.1     127.1M
 ➜ nix build .#firefox
 ➜ nix path-info -hS ./result
/nix/store/z0sch4i5k5xdmy575vmf7czd2149ar7k-firefox-118.0.1        1.1G
```

without speechd:
```
 ➜ nix build .#firefox
 ➜ nix path-info -hS ./result
/nix/store/1xd5q5qv12a7z7i0aw3a0i3q9aby9n56-firefox-118.0.1      981.0M
```

This is IMO way more reasonable and justifiable solution.

I created a PR with that #261281
