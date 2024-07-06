From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 19:24:24 +0000
Message-ID: <307880.rc1667417148@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667399789@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667399789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667417148
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/gen_compile_stubs.py b/pkgs/by-name/ld/ld64/gen_compile_stubs.py
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env python

I was going to say the same thing. If I made any change, I’d rather make it produce a string literal than rewrite in bash. I don’t particularly like scripting in bash, and this seems less readable than the Python. Python is also already a Darwin bootstrap requirement, so requiring it for ld64 does not add another dependency to the bootstrap.

Regarding csh, I don’t think it matters. I don’t know what anyone even does with the symbol, but ld64 embeds the string in the compiled binary, so I’ve included it to match what upstream does.
