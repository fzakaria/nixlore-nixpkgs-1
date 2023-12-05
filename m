From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: groff: renders weird ~ and ^ characters in man pages under UTF-8, since 1.23
Date: Tue, 05 Dec 2023 07:55:00 +0000
Message-ID: <271810.c1840191687@nixpkgs.nixlore.dev>
In-Reply-To: <271810@nixpkgs.nixlore.dev>
References: <271810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271810#issuecomment-1840191687
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the reply! I took a closer look at this today, and it seems that the current solution is already `man` specific: the `site.tmac` file is not applied globally, but only to the man page output; see e.g. [the relevant sections of the arch build script](https://gitlab.archlinux.org/archlinux/packaging/packages/groff/-/blob/e474b541a32fc905b4f748de0313acfb8b98c081/PKGBUILD#L56-60), or the current nixpkgs implementation:
https://github.com/NixOS/nixpkgs/blob/f38338ad11b408cfdb2403e36feb21f6ef78b05d/pkgs/tools/text/groff/default.nix#L81-L86
where `/usr/share/groff/site-tmac/{man,mdoc}.local` are the `man` specific customizations. This is documented in the _Files_ section in `man groff_{man,mdoc}`. Maybe it's better to move this to the man-db package instead of leaving it in groff? I have no idea...
