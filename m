From: "Bl4Cc4t" <Bl4Cc4t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csdevkit: Failed to build
Date: Fri, 20 Jun 2025 22:57:13 +0000
Message-ID: <418521.c2993072282@nixpkgs.nixlore.dev>
In-Reply-To: <418521@nixpkgs.nixlore.dev>
References: <418521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418521#issuecomment-2993072282
X-GitHub-Login: Bl4Cc4t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same error while trying to build `playwright-webkit`.
I am very certain that the "soname" bump from `libxml2.so.2` to `libxml2.so.16` ([introduced in version 2.14](https://gitlab.gnome.org/GNOME/libxml2/-/blob/v2.14.2/NEWS#L41-42)) is the cuplrit here.

Related issue: #418474
Related discussion in r/archlinux: [Recent attempted upgrade of libxml2 broke arch and pacman.](https://www.reddit.com/r/archlinux/comments/1kk7vph/recent_attempted_upgrade_of_libxml2_broke_arch)

On arch they had to [rebuild 371 packages that depended on libxml2](https://archlinux.org/todo/libxml2-2142-rebuild).
Not sure if there is any relation to it, but on all 3 known broken packages so far `patchelf` is used in some way, maybe in order to fix this problem updating [these ~50 packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+libxml2+patchelf+language%3ANix&type=code&l=Nix) helps?
