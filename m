From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Fri, 10 Nov 2023 19:47:21 +0000
Message-ID: <266270.c1806341311@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1806341311
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > do you find this agreeable if we revert #254268?
> 
> A full revert (including downgrade all packages depending on libpq), or just revert the nixos module part? Would
> 
> ```diff
> -base = if versionAtLeast config.system.stateVersion "23.11" then pkgs.postgresql_15
> +base = if versionAtLeast config.system.stateVersion "24.05" then pkgs.postgresql_15
> ```
> 
> be sufficient?

I believe that the issue only affects postgresql server, so a revert of the module default should be sufficient, since `libpq` is backwards compatible, right?
