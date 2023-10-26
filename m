From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curl: fix build failures due to needing to propagate frameworks
Date: Thu, 26 Oct 2023 16:30:34 +0000
Message-ID: <263598.rc1373443781@nixpkgs.nixlore.dev>
In-Reply-To: <263598.rc1373412330@nixpkgs.nixlore.dev>
References: <263598@nixpkgs.nixlore.dev> <263598.rc1373412330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263598#discussion_r1373443781
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -246,4 +246,106 @@ rec {
>          env = (args.env or {}) // { NIX_CFLAGS_COMPILE = toString (args.env.NIX_CFLAGS_COMPILE or "") + " ${toString compilerFlags}"; };
>        });
>      });
> +
> +  # Override SDK changes the SDK used to build the package. It does two things:

I can clean this and the other comments up.
