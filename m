From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: manually define __STDC_ISO_10646__ to fix the build issue against musl
Date: Sun, 26 Nov 2023 16:00:25 +0000
Message-ID: <270143.c1826821366@nixpkgs.nixlore.dev>
In-Reply-To: <270143@nixpkgs.nixlore.dev>
References: <270143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270143#issuecomment-1826821366
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`musl.git` says `include/stdc-predef.h:#define __STDC_ISO_10646__ 201206L`. Thus it feels like it should Just Work.

Do you know why the build for `pkgsMusl.libedit` does not fail today? Could it be that `pkgsCross.musl64.llvmPackages_16.libcxxStdenv` wrapper is using wrong path to default `musl` headers?
