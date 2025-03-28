From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update: Broken GitHub compare link inside commit.
Date: Fri, 28 Mar 2025 22:02:19 +0000
Message-ID: <394072.c2762673040@nixpkgs.nixlore.dev>
In-Reply-To: <394072@nixpkgs.nixlore.dev>
References: <394072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394072#issuecomment-2762673040
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce it with `airgeddon`, this is what I tried:
```bash
git checkout dc78b11d12338810b9c567291ac3bf35fa5c8681
nix run .#nix-update -- airgeddon --commit
```

The commit has a working diff link:
```console
airgeddon: 11.11 -> 11.41

Diff: https://github.com/v1s1t0r1sh3r3/airgeddon/compare/refs/tags/v11.11...v11.41

Changelog: https://github.com/v1s1t0r1sh3r3/airgeddon/blob/v11.41/CHANGELOG.md
```

Edit: adding `--version 11.41` gives a bad diff, my bad!

About the issue with `adminer`, I'm working on a fix.
