From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ldc: 1.36.0 -> 1.38.0, clean up
Date: Tue, 14 May 2024 04:45:24 +0000
Message-ID: <293417.c2109273380@nixpkgs.nixlore.dev>
In-Reply-To: <293417@nixpkgs.nixlore.dev>
References: <293417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293417#issuecomment-2109273380
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've found that the gtkd build failure is caused by the `substituteInPlace` call in the [postFixup hook](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gtkd/default.nix#L117). `substituteInPlace` invokes `chmod` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L914) and that's where it fails. Weird because this hasn't happened before...
> 
> I've tried reverting 9453650, which causes a new "cyclic reference" error.

What's weird is that I didn't have any issues compiling it. I'll try on my laptop as well, to see if that also works.
