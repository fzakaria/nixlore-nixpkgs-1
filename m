From: "doehyunbaek" <doehyunbaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin awk error / warning CFPropertyListCreateFromXMLData
Date: Sat, 06 Sep 2025 09:40:18 +0000
Message-ID: <307477.c3261704837@nixpkgs.nixlore.dev>
In-Reply-To: <307477@nixpkgs.nixlore.dev>
References: <307477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307477#issuecomment-3261704837
X-GitHub-Login: doehyunbaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be fixed in current master.

```bash
/nixpkgs_307477 cat mre.sh
#!/run/current-system/sw/bin/nix-shell
#!nix-shell -I nixpkgs=flake:github:nixos/nixpkgs/2b1f64b358f2cab62617f26b3870fd0ee375d848
#!nix-shell -i bash -p bash --pure

awk --version
true | awk -F= '{OFS = FS}'
~/nixpkgs_307477 nix-shell mre.sh
GNU Awk 5.2.2, API 3.2
Copyright (C) 1989, 1991-2023 Free Software Foundation.

This program is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program. If not, see http://www.gnu.org/licenses/.
2025-09-06 11:39:54.002 awk[49318:219517] CFPropertyListCreateFromXMLData(): Old-style plist parser: missing semicolon in dictionary on line 1. Parsing will be abandoned. Break on _CFPropertyListMissingSemicolon to debug.
2025-09-06 11:39:54.002 awk[49318:219517] CFPropertyListCreateFromXMLData(): Old-style plist parser: missing semicolon in dictionary on line 1. Parsing will be abandoned. Break on _CFPropertyListMissingSemicolon to debug.
~/nixpkgs_307477 
```

```bash
~/nixpkgs_307477 cat mre_master.sh 
#!/run/current-system/sw/bin/nix-shell
#!nix-shell -I nixpkgs=flake:github:nixos/nixpkgs/master
#!nix-shell -i bash -p bash --pure

awk --version
true | awk -F= '{OFS = FS}'
~/nixpkgs_307477 nix-shell mre_master.sh 
GNU Awk 5.3.2, API 4.0, PMA Avon 8-g1
Copyright (C) 1989, 1991-2025 Free Software Foundation.

This program is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program. If not, see http://www.gnu.org/licenses/.
~/nixpkgs_307477 
```
