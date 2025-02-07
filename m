From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-01-19: major updates
Date: Fri, 07 Feb 2025 23:04:40 +0000
Message-ID: <375144.c2644286693@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2644286693
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `master`  `python3Packages.androguard` fails as:

```
$ nix build --no-link -f. -L python3Packages.androguard
...
python3.12-androguard> applying patch /nix/store/0ihd8gmffhv6ppx0nv8hzfcrsp1d6dyg-drop-removed-networkx-formats.patch
python3.12-androguard> patching file androguard/cli/main.py
python3.12-androguard> Hunk #1 FAILED at 110.
python3.12-androguard> 1 out of 1 hunk FAILED -- saving rejects to file androguard/cli/main.py.rej
```

I suspect it's after 47c63624b29bdecf74571d082ebb93d6f3de7767 `python3Packages.androguard: 3.4.0a1 -> 4.1.2` (bisect fails early on other intermediate python package failures, thus have to guess).
