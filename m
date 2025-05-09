From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Fri, 09 May 2025 07:28:11 +0000
Message-ID: <404027.c2865457824@nixpkgs.nixlore.dev>
In-Reply-To: <404027@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#issuecomment-2865457824
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wolfgangwalther
> 
> > To me, this looks like the upstream build system needs changes - or we need to know about different options that it has, that we're not using, yet. TLDR: We need to be able to install into a different directory than we consume the existing dependency extensions from.
> 
> I can work on this upstream.

Cool. Support for DESTDIR would probably be the easiest solution that works. That means, you already get some absolute paths from pg_config like `/nix/store/xxxx-postgresql` (multiple different store paths for the different things). And instead of trying to install into that location, you just prepend DESTDIR to the absolute path. For us, DESTDIR will be another `/nix/store/yyyy-omnigres` path. The end result will be a path that you're installing to like `/nix/store/yyyy-omnigres/nix/store/xxxx-postgresql` etc.

`postgresqlBuildExtension` then moves the files in the output around to get rid of that second nix/store part.

The alternative would be a proper prefix for installation, that might be different than the paths from where you consume things. But that might be harder to implement and get right.
