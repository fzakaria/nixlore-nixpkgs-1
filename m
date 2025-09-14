From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sun, 14 Sep 2025 04:44:08 +0000
Message-ID: <391544.rc2347117062@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2347082491@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2347082491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2347117062
X-GitHub-Login: hsjobeki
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

This temporarily fixes your issue: https://github.com/NixOS/nixpkgs/pull/440459

This happens because freeformType was probably used with an either type at the root, which is wrong in most cases. 

To fix add another attrsOf to your freeformType that is the correct type. FreeformType needs to start with attrsOf, using either directly at the root is wrong and must be fixed in many places. 

I already started for a couple of places: 
https://github.com/NixOS/nixpkgs/pull/440462
