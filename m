From: "ehamberg" <ehamberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: 0.52.0 -> 1.1.0
Date: Mon, 21 Oct 2024 09:29:15 +0000
Message-ID: <345876.rc1808418439@nixpkgs.nixlore.dev>
In-Reply-To: <345876.rc1805240144@nixpkgs.nixlore.dev>
References: <345876@nixpkgs.nixlore.dev> <345876.rc1805240144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345876#discussion_r1808418439
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
> @@ -16,6 +16,12 @@ let
>            substituteInPlace rebar.config --replace ", warnings_as_errors" ""
>            '';
>        });
> +      json_polyfill = super.json_polyfill.overrideAttrs (_: {
> +        # don't attempt to remove beam file during build, as it won't exist for erlang >= 27

@chiroptical I investigated and found out that the `beam` files aren't placed in `$REBAR_DEPS_DIR/json_polyfill/ebin` during `nix build`, but in `ebin/`, so I adjusted the path so the `rm` succeeds instead of removing the `rm` call.

Updated the comment and `substituteInPlace`.
