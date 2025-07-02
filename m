From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Wed, 02 Jul 2025 21:14:24 +0000
Message-ID: <420675.c3029341856@nixpkgs.nixlore.dev>
In-Reply-To: <420675@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#issuecomment-3029341856
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why, because in theory these plugins can get updated seamlessly by r-ryantm and maintainers wouldn't need to do a lot about it except test and merge the bot PR. Currently I don't see any plugin that has `unstableGitUpdater` or `nix-update-script` with `--version=branch`, so as far as existing plugins are concerned this is a non-issue.

I thought about plugins where we have something like the following on a regular basis.
```
nushell 0.105.0 -> 0.106.0 | compatible plugin version 0.1.2 -> 0.1.2-unstable-2022-05-09
nushell 0.106.0 -> 0.107.0 | compatible plugin version 0.1.2-unstable-2022-05-09 -> 0.1.2-unstable-2022-05-31
nushell 0.107.0 -> 0.108.0 | compatible plugin version 0.1.2-unstable-2022-05-31 -> 0.1.3
nushell 0.108.0 -> 0.109.0 | compatible plugin version 0.1.3 -> 0.1.4
nushell 0.109.0 -> 0.110.0 | compatible plugin version 0.1.5 -> 0.1.5
nushell 0.110.0 -> 0.111.0 | compatible plugin version 0.1.5 -> 0.1.5-unstable-2022-07-31
nushell 0.111.0 -> 0.112.0 | compatible plugin version 0.1.5-unstable-2022-07-31 -> 0.2.0
nushell 0.112.0 -> 0.113.0 | compatible plugin version 0.2.0 -> 0.2.0-unstable-2022-08-15
```
