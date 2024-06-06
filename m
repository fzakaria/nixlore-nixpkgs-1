From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 12:49:11 +0000
Message-ID: <317646.c2152337057@nixpkgs.nixlore.dev>
In-Reply-To: <317646@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#issuecomment-2152337057
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it a problem to keep ${stdenv.shell}/bin/sh? Wouldn't it offer better compatibility for other shells like ash?

I've worked on cross compiling where the `buildInputs` and `nativeBuildInputs` are separate from each other. The `sh` will run on the host system, so it doesn't make sense to use the `sh` used to build the package (the build system).

The original commit patched `/bin/sh` because I thought it would be a tiny efficient blob of bytes, but its actually a symlink to `${bash}/bin/sh`. I would have liked to see ash there as well.

Since bash is probably already loaded, maybe it's still efficient?
