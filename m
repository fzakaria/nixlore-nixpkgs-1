From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Sat, 09 Nov 2024 13:18:04 +0000
Message-ID: <354029.c2466211353@nixpkgs.nixlore.dev>
In-Reply-To: <354029@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#issuecomment-2466211353
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests failing in CI:
```error: builder for '/nix/store/g7a9vwbaazqins08gjiwhilka8l53f4f-nixos-rebuild-ng-0.0.0.drv' failed with exit code 1;
       last 25 log lines:
       >     [
       >   -     {
       >   -         'current': False,
       >   -         'id': 1,
       >   -         'timestamp': <ANY>,
       >   -     },
       >         {
       >             'current': True,
       >             'id': 2,
       >   -         'timestamp': <ANY>,
       >   +         'timestamp': '2024-11-09 08:08:39',
       >         },
       >         {
       >             'current': False,
       >             'id': 3,
       >   -         'timestamp': <ANY>,
       >   +         'timestamp': '2024-11-09 08:08:39',
       >   +     },
       >   +     {
       >   +         'current': False,
       >   +         'id': 1,
       >   +         'timestamp': '2024-11-09 08:08:39',
       >         },
       >     ]
       > ========================= 2 failed, 19 passed in 0.37s =========================
       For full logs, run 'nix log /nix/store/g7a9vwbaazqins08gjiwhilka8l53f4f-nixos-rebuild-ng-0.0.0.drv'.
```
I know the reason why. The function `get_generations` processes the entries in the order they return from the filesystem. I could change the test to check the list in any order, but it is probably a good idea to enforce the ordering in this case by sorting by generation id.
