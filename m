From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Tue, 13 May 2025 22:32:32 +0000
Message-ID: <406825.rc2087723290@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2087553126@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2087553126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2087723290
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

I don’t know if there’s an actual risk of missing channel breaks because of not matching Hydra here, as I said in https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2087591295. But by gathering attrpaths per‐system we definitely do hide issues where Hydra won’t even consider building a package. I was just pointing that out as an unfortunate thing that is nonetheless less important than catching channel breaks.
