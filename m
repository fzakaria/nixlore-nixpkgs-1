From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris fails to start Steam
Date: Sun, 22 Sep 2024 17:38:03 +0000
Message-ID: <342090.c2366886550@nixpkgs.nixlore.dev>
In-Reply-To: <342090@nixpkgs.nixlore.dev>
References: <342090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342090#issuecomment-2366886550
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.
I ran a bisect starting from the revision that worked for me. I think this commit https://github.com/NixOS/nixpkgs/commit/7f972523f363485afc6154f7ec195bc532316ce7 is the issue.

I don't know why the  steam package needs `/etc/NIXOS`.
Launching steam normally works but it doesn't start from inside Lutris because it can't find that file. Removing the bind fixed the issue for me. 
[0001-Removed-etc-NIXOS-bind-added-in-steam-fix-32bit-driv.txt](https://github.com/user-attachments/files/17090611/0001-Removed-etc-NIXOS-bind-added-in-steam-fix-32bit-driv.txt)

@SuperSandro2000 Would you look into it? 
Thanks 

bisect log:
```console
❯ git bisect log
git bisect start
# status: waiting for both good and bad commits
# good: [c374d94f1536013ca8e92341b540eba4c22f9c62] pt2-clone: 1.69.2 -> 1.70
git bisect good c374d94f1536013ca8e92341b540eba4c22f9c62
# status: waiting for bad commit, 1 good commit known
# bad: [71e91c409d1e654808b2621f28a327acfdad8dc2] ananicy-rules-cachyos: 0-unstable-2024-07-27 -> 0-unstable-2024-08-26 (#337863)
git bisect bad 71e91c409d1e654808b2621f28a327acfdad8dc2
# good: [fedf7e56f2c23d46defd3171463409809f8bc6e9] Merge pull request #336911 from r-ryantm/auto-update/podman-tui
git bisect good fedf7e56f2c23d46defd3171463409809f8bc6e9
# good: [8f9652cf1d33f20cd56f4fa34b0251d80064c7a8] Merge pull request #337309 from fabaff/faraday-plugins-bump
git bisect good 8f9652cf1d33f20cd56f4fa34b0251d80064c7a8
# bad: [e2f166c8ff18489a888bef49c37f07ecf45056b2] python312Packages.openapi-core: 0.19.2 -> 0.19.3 (#337361)
git bisect bad e2f166c8ff18489a888bef49c37f07ecf45056b2
# bad: [ed5e3c37ac005ba12ea3f3939e8547e676d6babd] automake117x: init 1.17 (#329245)
git bisect bad ed5e3c37ac005ba12ea3f3939e8547e676d6babd
# good: [45ab79d8cb0862de22a67abbbb8ec096d6f40552] ngtcp2: 1.6.0 -> 1.7.0 (#337026)
git bisect good 45ab79d8cb0862de22a67abbbb8ec096d6f40552
# bad: [5ab8ad934a06fa59cdc7c1091c2cbfcf04541079] vscode-extensions.huytd.nord-light: init at 0.1.1 (#336540)
git bisect bad 5ab8ad934a06fa59cdc7c1091c2cbfcf04541079
# bad: [36dd860c7b3ce383388a4f8aba6c56e46f277969] lsd: 1.1.3 -> 1.1.5 (#337467)
git bisect bad 36dd860c7b3ce383388a4f8aba6c56e46f277969
# good: [28d45487fa22944fbf6b1e417267731df169c523] metacity, gnome-notes: Fixups for #333917 (#337452)
git bisect good 28d45487fa22944fbf6b1e417267731df169c523
# bad: [dc8cfc565e66c9d95293836fade61dbc6f97497e] steam: use 32bit compatible ldd
git bisect bad dc8cfc565e66c9d95293836fade61dbc6f97497e
# bad: [52cf1248c12866f2f58c03c7aedb3b4c0b1dec8d] git-blame-ignore-revs: add steam formatting commit
git bisect bad 52cf1248c12866f2f58c03c7aedb3b4c0b1dec8d
# bad: [7f972523f363485afc6154f7ec195bc532316ce7] steam: fix 32bit driver check
git bisect bad 7f972523f363485afc6154f7ec195bc532316ce7
# first bad commit: [7f972523f363485afc6154f7ec195bc532316ce7] steam: fix 32bit driver check
```
