From: "sentientmonkey" <sentientmonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: x3270
Date: Thu, 18 Apr 2024 05:26:52 +0000
Message-ID: <304984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304984
X-GitHub-Login: sentientmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *x3270* on darwin fails due to missing macOs dependencies (libiconv/Security)

### Build log

```
error: builder for '/nix/store/mrfr4rsv34x5p1j2hg9k5x4azhjpbwwp-x3270-4.0ga9.drv' failed with exit code 1;
       last 10 log lines:
       > checking for forkpty... yes
       > checking for library containing gethostbyname... none required
       > checking for library containing socket... none required
       > checking iconv.h usability... yes
       > checking iconv.h presence... yes
       > checking for iconv.h... yes
       > checking for library containing libiconv... no
       > checking for library containing iconv... no
       > configure: error: No iconv library function
       > configure: error: ./configure failed for lib
```

### Additional context

The are a few things missing that are need to get this to work on macOS
* use & link iconv
* use Security package for headers
* disable x3270 build (the other unix builds are fine)

### Notify maintainers

@anna328p 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
→ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/xkkpiw8wj0cglvkzpp8gd2h5mgsq1kik-DarwinTools-1
  /nix/store/highid3c54gk59sxhibjhkyq2s2yvrch-nix-info
copying path '/nix/store/xkkpiw8wj0cglvkzpp8gd2h5mgsq1kik-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/highid3c54gk59sxhibjhkyq2s2yvrch-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(scott): `"home-manager, nixpkgs"`
 - channels(root): `"home-manager, nixpkgs"`
 - nixpkgs: `/Users/scott/.nix-defexpr/channels/nixpkgs`
```
---

I have a fixed package for this that I can open a PR for

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304984
