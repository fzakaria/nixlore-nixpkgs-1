From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: 0.52.0 -> 1.1.0
Date: Thu, 17 Oct 2024 18:27:51 +0000
Message-ID: <345876.rc1805240144@nixpkgs.nixlore.dev>
In-Reply-To: <345876.patch.040826a94f4d@nixpkgs.nixlore.dev>
References: <345876@nixpkgs.nixlore.dev> <345876.patch.040826a94f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345876#discussion_r1805240144
X-GitHub-Login: chiroptical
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

Could be worth explaining why it won't exist?
