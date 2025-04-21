From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Mon, 21 Apr 2025 14:49:26 +0000
Message-ID: <347965.c2818646340@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2818646340
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give an example of some of these systems? I'm very much infavor of having things work out of the box, but we cannot support all locations and formats. The current patch covers arch, debian, and EL linuxes, which is a pretty large chuck of linuxes. 

The current patch set is for `locale-archive`. This patch looks in a few locations for the archive as well as the environment variable `LOCALE_ARCHIVE`. It is far beyond the scope of this patch to look for the exploded (not in an archive file) locale files that may be in other places.

Keep in mind that on nixos the _only_ way to get locales is via setting the `LOCALE_ARCHIVE` environment variable. 

It may be better to open a new issue for supporting the unpacked locales on the non-nixos linuxes.
