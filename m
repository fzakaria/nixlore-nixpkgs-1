From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Tue, 13 May 2025 20:08:41 +0000
Message-ID: <406825.rc2087553126@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.03682f30e544@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.03682f30e544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2087553126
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

Since #406266, we're not using the same set of attrpaths for all eval jobs anymore. Each job generates their own attrpaths. (Edit: Even though they are currently generated for the same system, still!)

Thus, can we skip the whole "unique union" thing? It should be enough to have every matrix job for eval have the attrpaths for the evaluated system and not others, right?

(And I think the new release checks job works the same way)
