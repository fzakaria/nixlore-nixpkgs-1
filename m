From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: add extensionCheck helper
Date: Thu, 04 Apr 2024 06:17:45 +0000
Message-ID: <299756.rc1550989449@nixpkgs.nixlore.dev>
In-Reply-To: <299756.patch.b69d0b2decc5@nixpkgs.nixlore.dev>
References: <299756@nixpkgs.nixlore.dev> <299756.patch.b69d0b2decc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299756#discussion_r1550989449
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -242,6 +243,21 @@ let
> [...]
> +            passAsFile = [ "sql" ];
> +            checkPhase = ''
> +              runHook preCheck
> +              psql -a -v ON_ERROR_STOP=1 -f $sqlPath
> +              runHook postCheck
> +            '';
> +            installPhase = "touch $out";
> +          } // extraArgs);

Do you have any cases for `extraArgs` in mind already?
