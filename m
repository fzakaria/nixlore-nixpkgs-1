From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Fri, 08 Mar 2024 19:04:29 +0000
Message-ID: <292993.rc1518178628@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518079670@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518079670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518178628
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +    argsWithDefaults = args // {
> +      # default values are not collected in @args, so we need to list them explicitly
> +      inherit enableSystemd gssSupport pythonSupport;
> +
> +      stdenv = stdenv';
> +    };
> +    builder = import ./autotools.nix argsWithDefaults;

I removed the last two commits (autotools.nix split) in the last push and will bring up the issue later, again.
