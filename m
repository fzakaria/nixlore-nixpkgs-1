From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 12:10:40 +0000
Message-ID: <317646.c2152252345@nixpkgs.nixlore.dev>
In-Reply-To: <317646@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#issuecomment-2152252345
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've changed `${stdenv.shell}/bin/sh` to `${bash}/bin/sh`, since it is run on the host and isn't related to the build environment.

When I attempted to use NixNG (which uses nixpkgs) [a Nix distribution for containers, like alpine], one important goal was to replace `bash` with `busybox ash` because it is much smaller. I think, using it with default shell makes sense. But I'm also not certain of the nuanced consequences of this. I hear you want to think of the `host` but I saw this as the build of the `erlang` package.

Why is it a problem to keep `${stdenv.shell}/bin/sh`? Wouldn't it offer better compatibility for other shells like `ash`?

Please notice, I don't know the correct answer here. I'm seeking to understand.
