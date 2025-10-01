From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/hocon: types refactoring
Date: Wed, 01 Oct 2025 15:14:58 +0000
Message-ID: <422474.rc2394977931@nixpkgs.nixlore.dev>
In-Reply-To: <422474.patch.bee7871f9808@nixpkgs.nixlore.dev>
References: <422474@nixpkgs.nixlore.dev> <422474.patch.bee7871f9808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422474#discussion_r2394977931
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
> @@ -97,36 +97,52 @@ in
>                optional = value.optional or false;
>                _type = "substitution";
>              };
> -      };
>  
> +        types = {

@Stunkymonkey do you have any thoughts about using `format.lib.types` as the place for these? Would it be better to use something like `format.subtypes` and reserve the `lib` attrset for functions only, or do we view `lib` as an equivalent to the global `lib` with equivalent namespacing? (`format.types` is probably too close to `format.type` and will likely cause typos with possibly confusing error messages)

There's seemingly no other formats exposing these sort of relevant types at the moment, so this PR will probably set the precedent.
