From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix source download
Date: Thu, 28 Dec 2023 19:54:58 +0000
Message-ID: <277064.c1871451566@nixpkgs.nixlore.dev>
In-Reply-To: <277064@nixpkgs.nixlore.dev>
References: <277064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277064#issuecomment-1871451566
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `php` is the only issue, then this sounds like a case for nix-phps.

Also, the tarball for `ncurses` is cached by `cache.nixos.org`[1] for exactly the reason that release tarballs tend to be volatile from time to time, so this is neither case of "22.11 is unusable" because we still have a binary cache nor acceptable as it's EOL for almost half a year.

[1] Checked like this:

```
$ g describe 
22.11-4256-g825ab3126df3
$ nix-build -A ncurses.src               
this path will be fetched (3.44 MiB download, 3.45 MiB unpacked):
  /nix/store/0xiwj5b1vsxpzvqw2y16x86ya4k2f36p-ncurses-6.3-20220507.tgz
copying path '/nix/store/0xiwj5b1vsxpzvqw2y16x86ya4k2f36p-ncurses-6.3-20220507.tgz' from 'https://cache.nixos.org'...
/nix/store/0xiwj5b1vsxpzvqw2y16x86ya4k2f36p-ncurses-6.3-20220507.tgz
$ nix-hash /nix/store/0xiwj5b1vsxpzvqw2y16x86ya4k2f36p-ncurses-6.3-20220507.tgz --type sha256 --base32 --flat 
02y4n4my5qqhw3fdhdjv1zc9xpyglzlzmzjwq2zcwbwv738255ja
```
