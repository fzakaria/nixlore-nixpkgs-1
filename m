From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 10 Jun 2024 01:04:45 +0000
Message-ID: <317772.rc1632475729@nixpkgs.nixlore.dev>
In-Reply-To: <317772.patch.9ebed2c8ea6d@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.patch.9ebed2c8ea6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1632475729
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -64,13 +67,13 @@
> [...]
>  
>        htmlDocs = {
> -        nixpkgsManual = jobs.manual;
> +        nixpkgsManual = builtins.mapAttrs (_: jobSet: jobSet.manual) jobs;
>          nixosManual = (import ./nixos/release-small.nix {
>            nixpkgs = self;
> -        }).nixos.manual.x86_64-linux;
> +        }).nixos.manual;

Note that before this PR, `nixpkgsManual`/`nixosManual` were derivations (hardcoded to `x86_64-linux`), but now they're an attribute set of derivations, so it would break for any tooling that doesn't expect that. We're getting bitten by Flakes poor system handling here :sweat_smile:

In this particular case though I don't think it's a problem: Flakes doesn't specify any inherent stability promises to output attributes, and these attributes are not even mentioned anywhere in Nixpkgs. If this Flake attribute was consumed by automated tooling for example, we'd have a problem.

So, no change necessary here imo, but just wanted to point it out, because it's very easy to break consumers with this kind of thing.
