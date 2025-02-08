From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-01-19: major updates
Date: Sat, 08 Feb 2025 06:24:55 +0000
Message-ID: <375144.c2644535544@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2644535544
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 311264ff81727eb83200a53d2b099a6cd6812669 `python3Packages.cstruct: 5.3 -> 6.0` broke `jefferson` (a diffoscope `dependency`) on `master` as:
```
$ nix build --no-link -f. jefferson -L
...
jefferson> Checking runtime dependencies for jefferson-0.4.5-py3-none-any.whl
jefferson>   - cstruct<6.0,>=5.2 not satisfied by version 6.0
```
