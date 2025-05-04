From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 21:14:25 +0000
Message-ID: <404027.rc2072715519@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2072582234@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2072582234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072715519
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,87 @@
> [...]
> +}:
> +
> +let
> +  postgresqlPy = postgresql.override { pythonSupport = true; python3 = python3;};
> +in
> +postgresqlBuildExtension (finalAttrs: {
> +  pname = "omnigres";
> +  version = "74ab3167d32e47fec790bb54a979780f7f9f1a28";

Technically, Omnigres' master is the "stable" branch – this is where released versions of individual extensions go. Omnigres as a whole doesn't have a version (at least, not yet), so dating or DateCal would be appropriate.

An alternative solution would be to define a function for Omnigres extensions and build them individually. Then they all would have appropriate versions. The downside would be the necessity to bump them up individually, which can be a lot of work – we have 30+ extensions so far.
