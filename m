From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sun, 14 Sep 2025 02:29:11 +0000
Message-ID: <391544.rc2347082491@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2347082491
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1383,17 +1414,50 @@ let
> [...]
> +                    rec {
> +                      valueMeta = {
> +                        inherit headError;
> +                      };
> +                      headError = {
> +                        message = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
> +                      };
> +                      value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.";

I'm reaching this `abort` statement when trying to merge two definitions of a submodule that has a custom `freeformType`.

The definition of the submodule is [here](https://github.com/NixOS/nixpkgs/blob/391c3e31e1e986a82546379fecba7b0c85cf549e/nixos/modules/services/networking/pangolin/default.nix#L153-L244) (it only happens when `pkg != "pangolin"`). It also works fine when the only definition is the `default` in the module itself, but as soon as it tries to merge with the definitions in a NixOS configuration, it'll reach the `abort`.

Reverting all fourteen commits fixes this issue, and the submodule is merged normally.
