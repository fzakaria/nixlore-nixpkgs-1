From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: remove `withoutJit` passthru
Date: Fri, 01 Nov 2024 15:00:56 +0000
Message-ID: <352679.rc1825924188@nixpkgs.nixlore.dev>
In-Reply-To: <352679.rc1825853642@nixpkgs.nixlore.dev>
References: <352679@nixpkgs.nixlore.dev> <352679.rc1825853642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352679#discussion_r1825924188
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -38,7 +38,7 @@ let
>        #     package = pkgs.postgresql_<major>;
>        #   };
>        # works.
> -      base = if cfg.enableJIT then cfg.package.withJIT else cfg.package.withoutJIT;
> +      base = if cfg.enableJIT then cfg.package.withJIT else cfg.package;

Ok. I see that the contents of my PR is not what we want.

I am still having a hard time to understand the motivation for providing 2 ways to enable Jit instead of just one. As we have seen above, having 2 ways introduces ambiguity. When looking at the module documentation, where can I see that the value specified via `enableJit` overrides the jitiness that I have specified via `package`?

Can you help me find a fix so that I can improve this PR?
