From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pg_config: The real pg_config can be found in the -dev output.
Date: Mon, 11 Nov 2024 20:15:45 +0000
Message-ID: <355261.c2468952097@nixpkgs.nixlore.dev>
In-Reply-To: <355261@nixpkgs.nixlore.dev>
References: <355261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355261#issuecomment-2468952097
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but running pg_config directly does not work either.

Running pg_config directly from the default output is not expected to work.

You'll need to run pg_config from the `-dev` output instead. This is also returned as part of the error message.

Run `nix shell github:NixOS/nixpkgs/e1b70fb06158edd5dde073031fb367b6e709cf3f#postgresql_17.dev --command pg_config` instead.

> I ran into this issue while running timescaledb-tune

I *think*, from looking at the source code, that you can pass a `--pg-config=<path>` option to it. Make sure to reference the dev output and you should be good.
