From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: 3.11 -> 3.12
Date: Tue, 27 May 2025 17:12:54 +0000
Message-ID: <399962.r2871908650@nixpkgs.nixlore.dev>
In-Reply-To: <399962@nixpkgs.nixlore.dev>
References: <399962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399962#pullrequestreview-2871908650
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/62b852f6c6742134ade1abdd2a21685fd617a291/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More, tested after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/62b852f6c6742134ade1abdd2a21685fd617a291):

* [x] `grep text`
* [x] `grep -E '[rR]eg[eE]x'`
* [x] `egrep '[rR]eg[eE]x'`
* [x] `grep -A1 head`
* [x] `grep -v uninteresting`
* [x] `find -print0 | grep -z filename`
* [x] `grep -F .pdf`
* [x] `fgrep .pdf`
* [x] `grep --color=never text`
* [x] `grep --color=always text | cat`
* [x] `grep -c text`
* [x] `grep -q text && echo match`

##### Comments

The [savannah home page](https://savannah.gnu.org/projects/grep) claims the license is GPL 2 or later.  However, [all](https://www.gnu.org/software/grep) [other](https://cgit.git.savannah.gnu.org/cgit/grep.git/tree/COPYING?h=v3.12&id=3f8c09ec197a2ced82855f9ecd2cbc83874379ab) [sources](https://cgit.git.savannah.gnu.org/cgit/grep.git/tree/src/grep.c?h=v3.12&id=3f8c09ec197a2ced82855f9ecd2cbc83874379ab) state GPL 3 or later as license.  So the `license` statement in our `meta` block is probably correct.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
