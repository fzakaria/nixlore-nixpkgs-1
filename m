From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.05] libarchive: 3.7.8 -> 3.8.0
Date: Wed, 28 May 2025 21:53:21 +0000
Message-ID: <411754.c2917701521@nixpkgs.nixlore.dev>
In-Reply-To: <411754@nixpkgs.nixlore.dev>
References: <411754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411754#issuecomment-2917701521
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that @vcunat has some concerns [on Matrix](https://matrix.to/#/!ZRgXNaHrdpGqwUnGnj:nixos.org/$Rtwli1N0Ojc5uM55FOFmdf5zRXXPqun67b8I0G385dg?via=nixos.org&via=matrix.org&via=nixos.dev) about backporting.

This release does introduce new features in addition to security fixes, but it should not be breaking. The only "breaking" change that I can think of is https://github.com/libarchive/libarchive/pull/2607 which disallows multiple `--files-from`/`-T` arguments which did not work anyways and would result in incorrect behavior.

Alternatively, we can manually apply the security-relevant patches (Debian-style) but I don't think it's worth the effort.
