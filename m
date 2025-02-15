From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: fix pg_config --libdir
Date: Sat, 15 Feb 2025 21:45:00 +0000
Message-ID: <382380.rc1957196420@nixpkgs.nixlore.dev>
In-Reply-To: <382380.rc1957192999@nixpkgs.nixlore.dev>
References: <382380@nixpkgs.nixlore.dev> <382380.rc1957192999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382380#discussion_r1957196420
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -12,6 +12,7 @@
>    # build dependencies
>    bison,
>    flex,
> +  makeWrapper,

I'd like to understand why one or the other would be better. I just looked up the nixpkgs manual, which reads:

> Using the makeBinaryWrapper implementation is usually preferred, as it creates a tiny compiled wrapper executable, that can be used as a shebang interpreter. This is needed mostly on Darwin, where shebangs cannot point to scripts, [due to a limitation with the execve-syscall](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working).

I don't get what a shebang has to do with it. `pg_config` is surely not used as a shebang.

Why do you think `makeBinaryWrapper` is better?
