From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Tue, 17 Sep 2024 09:47:06 +0000
Message-ID: <341421.rc1762891225@nixpkgs.nixlore.dev>
In-Reply-To: <341421.patch.0c4776764125@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev> <341421.patch.0c4776764125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#discussion_r1762891225
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pg_config.sh b/pkgs/servers/sql/postgresql/pg_config.sh
> @@ -0,0 +1,34 @@
> [...]
> +# the default output. The real pg_config is happy.
> +# Some extensions, e.g. timescaledb, use the reverse logic and look for pg_config
> +# in the same path as the "postgres" binary to support multi-version-installs.
> +# Thus, they will end up calling this script during build, even though the real
> +# pg_config would be available on PATH, provided by nativeBuildInputs. To help
> +# this case, we're checking whether *this* script is the same as the one available
> +# in PATH, and if not we're redirecting the call there.
> +# If this script is called directly, we can't do anything except to error out.

That's well-written, thank you.
