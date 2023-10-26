From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curl: fix build failures due to needing to propagate frameworks
Date: Thu, 26 Oct 2023 17:26:59 +0000
Message-ID: <263598.rc1373506536@nixpkgs.nixlore.dev>
In-Reply-To: <263598.rc1373491299@nixpkgs.nixlore.dev>
References: <263598@nixpkgs.nixlore.dev> <263598.rc1373491299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263598#discussion_r1373506536
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -246,4 +246,103 @@ rec {
>          env = (args.env or {}) // { NIX_CFLAGS_COMPILE = toString (args.env.NIX_CFLAGS_COMPILE or "") + " ${toString compilerFlags}"; };
>        });
>      });
> +
> +  # Overriding the SDK changes the Darwin SDK used to build the package, which:
> +  # * Ensures that the compiler and bintools have the correct Libsystem version; and
> +  # * Replaces any SDK references with those in the SDK corresponding to requested SDK version.

Fixed the typo.
