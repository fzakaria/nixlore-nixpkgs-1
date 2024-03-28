From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] discord: add python script to automate updates
Date: Thu, 28 Mar 2024 13:18:34 +0000
Message-ID: <299758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299758
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Since Discord has so many branches and platforms, and all of them use different versions, I think this will come in handy.

Essentially, the way it works is that we follow a redirect from the static download links to get the latest version, then download them to hash them. After that, we get a print, which we can use to make the commit.

Currently, the way I parse old versions isn't that great, so if there is a better way to do it, please let me know.

# Usage
```console
$ python discord-updater.py

## Checking updates for x86_64-linux ##

discord: 0.0.46 -> 0.0.47 (sha256-4cELs7K7DAfzbA0/BwAkKraTD7z58jzOf1J3Our3CwM=)
No new version for discord-ptb. Current version: 0.0.76
discord-canary: 0.0.323 -> 0.0.326 (sha256-MxiFhd7tLvL1tBRc451qjCFZlmGM8IolckExp0sR3y8=)
No new version for discord-development. Current version: 0.0.16

## Checking updates for x86_64-darwin ##

discord: 0.0.296 -> 0.0.298 (sha256-GlTebQ16sRgHdpB9+Jw7dn+KVZ6qIrAmWBSypTcoFmE=)
discord-ptb: 0.0.102 -> 0.0.105 (sha256-X5bYO1D5eWTYh22v4R274OhjTsVv70XCyrMqeRlt0Bo=)
discord-canary: 0.0.435 -> 0.0.451 (sha256-psVm0eXDHVBGNb/R0kHbvz/4ilyIg4xlOj/CwkwlvgM=)
discord-development: 0.0.31 -> 0.0.39 (sha256-nZV9LK3eGpXK/2wQKJBn3K2Ud6uBk8aammkeE00rWx0=)
```
Afterwards you can easily change the version and hash and commit.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299758
base-commit: c3e603e788171c64c4f1a0a7901c860fbcd13f0c
