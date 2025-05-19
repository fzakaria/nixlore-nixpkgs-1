From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: missing `pg_config` executable in nixos-unstable and nixos-2505
Date: Mon, 19 May 2025 16:43:19 +0000
Message-ID: <408785.c2891655958@nixpkgs.nixlore.dev>
In-Reply-To: <408785@nixpkgs.nixlore.dev>
References: <408785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408785#issuecomment-2891655958
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's intended. From the release notes:

> postgresql and libpq don't provide pg_config by default anymore. Instead, pg_config is available via postgresql.pg_config or libpq.pg_config. This allowed implementing it as a shell script, which can be built for both the build and host systems when cross-compiling. If your build fails to find pg_config, add postgresql.pg_config or libpq.pg_config to nativeBuildInputs.
