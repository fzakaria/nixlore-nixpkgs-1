From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 21:32:50 +0000
Message-ID: <406825.rc2089786756@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2087553126@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2087553126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2089786756
X-GitHub-Login: wolfgangwalther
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

> Notice how some attrs just don't exist when Hydra evals it?

Exactly. Hydra, because it evaluates attrpaths for x86_64-linux only, does not have those attrpaths. So we won't catch an eval issue for those attrpaths either. But we can do better, if we do attrpaths for the correct system - then we can eval those as well and avoid even more problems than hydra can.

> The attrpath in question only existed when evaling on Darwin, so Hydra never caught it.

Uhm, but isn't that an argument exactly for what I am saying?

Maybe... we are talking about the same thing after all?

To rephrase my intent: I don't want to do as hydra does, but better. Does that make sense?
