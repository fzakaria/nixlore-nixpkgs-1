From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tofi package segmentation fault
Date: Mon, 19 Feb 2024 15:36:29 +0000
Message-ID: <289495.c1952714057@nixpkgs.nixlore.dev>
In-Reply-To: <289495@nixpkgs.nixlore.dev>
References: <289495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289495#issuecomment-1952714057
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It waits for stdin if you just call it with `tofi` (or something like that, similar to `dmenu`)
To test whether it works:
```bash
echo "1\n2\n3" | tofi
```
Seems to work on both my current `nixos-unstable` (a4d4fe8c5002202493e87ec8dbc91335ff55552c) and with commit from issue (842d9d80cfd4560648c785f8a4e6f3b096790e19):
```bash
nix shell github:nixos/nixpkgs/842d9d80cfd4560648c785f8a4e6f3b096790e19#tofi
echo "1\n2\n3" | tofi
```
displays menu with 1, 2, 3 entries.
After choosing one of them prints the choice in terminal.
