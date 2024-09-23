From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Mon, 23 Sep 2024 10:41:09 +0000
Message-ID: <341421.rc1771173878@nixpkgs.nixlore.dev>
In-Reply-To: <341421.rc1770907558@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev> <341421.rc1770907558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#discussion_r1771173878
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pg_config.sh b/pkgs/servers/sql/postgresql/pg_config.sh
> @@ -0,0 +1,35 @@
> +# The real pg_config needs to be in the same path as the "postgres" binary

> The reason being editor tooling reading the shebang to know what highlights and checks to apply.

I thought about that, too, and briefly wondered whether to add a `# shellcheck shell=bash` directive to be able to run shellcheck directly on the file. But since `writeShellApplication` includes shellchecking, I didn't see the need for that. My editor highlights correctly without the shebang, too.

But yeah, I can see this as a valid reason to do it.
