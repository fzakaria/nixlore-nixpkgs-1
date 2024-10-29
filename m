From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocsinventory-agent: 2.10.1 -> 2.10.4
Date: Tue, 29 Oct 2024 19:50:14 +0000
Message-ID: <351733.c2445195495@nixpkgs.nixlore.dev>
In-Reply-To: <351733@nixpkgs.nixlore.dev>
References: <351733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351733#issuecomment-2445195495
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @totoroot,

The binary is working as expected because the OCS Inventory NixOS test is passing

But indeed, there are a few warnings when running ocsinventory-agent:

```
Duplicate specification "R|remotedir=s" for option "r"
Duplicate specification "p|password=s" for option "p"
```

These warnings appear to be related to the GetOpt-Long Perl package.

The GetOpt-Long dependency in nixpkgs was recently upgraded to 2.58 (21th September), which introduced these warnings, see commit https://github.com/nixOS/nixpkgs/commit/dd115b346000967a5602fefa7b1bea6c5f310664 / #343459

Indeed, since [GetOpt-Long v2.55](https://github.com/sciurius/perl-Getopt-Long/releases/tag/R2.57), GetOpt-Long treats single-letter options as case-sensitive.

However, OCS Inventory Agent uses several single letter options (-p/-P, -r/-R) that don't respect the breaking rule introduced in GetOpt-Long recently. Example: https://github.com/OCSInventory-NG/UnixAgent/blob/v2.10.4/lib/Ocsinventory/Agent/Config.pm#L127.
