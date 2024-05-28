From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Build standard terminfo dirs into static ncurses
Date: Tue, 28 May 2024 06:18:58 +0000
Message-ID: <311411.c2134426373@nixpkgs.nixlore.dev>
In-Reply-To: <311411@nixpkgs.nixlore.dev>
References: <311411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311411#issuecomment-2134426373
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems to suggest removing `enableStatic`, right?
> Did I read that wrong?

Partly wrong yes. I'm suggesting to remove `enableStatic`, but rely instead upon `stdenv.hostPlatform.isStatic` - so that `pkgsStatic.ncurses` and/or `pkgsStatic.pkgsMusl.ncurses` will make the expression add the `configureFlags` you are missing.

> This would make impossible to link statically in a nixpkgs "version" like `pkgsMusl`, which is what @nh2 has made possible in many cases, see #43795

OK I wasn't aware of this effort. I had in the past good experience with `pkgsStatic.pkgsMusl` and `pkgsMusl.pkgsStatic`, so that's why I suggested you to try out `pkgsStatic.pkgsMusl.ncurses`, and perhaps also try (it could be equivalent) `pkgsMusl.pkgsStatic.ncurses`, as I'm curious to know how will it work for you - that's what I asked you to try to use in [my long comment](https://github.com/NixOS/nixpkgs/pull/311411#issuecomment-2134340753). Please try out these attribute as an alternative :pray:.
