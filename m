From: "x3lfyn" <x3lfyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Sun, 02 Jun 2024 22:44:30 +0000
Message-ID: <313760.c2144045225@nixpkgs.nixlore.dev>
In-Reply-To: <313760@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#issuecomment-2144045225
X-GitHub-Login: x3lfyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i moved `bun` package to `pkgs/by-name/bu/bun/package.nix`. baseline is now passtru of `bun` with `bunBaseline = pkgs.bun.passthru.baseline` in `all-packages.nix`. all that satifsfies check-by-name. if just move `bunBaseline` to `pkgs/by-name/bu/bunBaseline/package.nix`, check-by-name fails with message: 
```
pkgs/by-name/bu/bunBaseline: File package.nix at line 4 contains the path expression "../../../development/web/bun/bun.nix" which may point outside the directory of that package.
This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
```
