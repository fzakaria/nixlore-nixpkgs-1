From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Tue, 13 May 2025 20:33:43 +0000
Message-ID: <406825.rc2087588961@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2087553126@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2087553126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2087588961
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -36,26 +36,48 @@ let
> [...]
>  
>    attrpathsSuperset =
> +    {
> +      # Evaluates attrpaths from all supported systems, then takes the unique union of the
> +      # results. This isn't the default because it doesn't match Hydra's behavior, but this
> +      # can be useful for testing sets whose existence is gated on some platform. For
> +      # example, strict mode would have caught https://github.com/NixOS/nixpkgs/pull/406303.
> +      evalSystems ? [ "x86_64-linux" ],

Note that Hydra gathers attrpaths on `x86_64-linux` only, which results in various weird behaviour. I don’t think we need to match that in CI *unless* it can result in a channel‐blocking eval issue that otherwise wouldn’t be caught, though. (I don’t know whether one is possible.)

Some indication that conditioning attrpath existence on platform ruins your chances for Hydra to build your package would be nice, but is not essential.
