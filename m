From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 28 Feb 2025 12:34:02 +0000
Message-ID: <385143.rc1975339563@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1973368015@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1973368015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1975339563
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -882,6 +882,13 @@ rec {
> [...]
>  
> +    overlayType = lib.mkOptionType {
> +      name = "nixpkgs-overlay";
> +      description = "nixpkgs overlay";
> +      check = lib.isFunction;
> +      merge = lib.mergeOneOption;
> +    };
> +

Maybe I'm misinterpreting, but wouldn't [`mergeOneOption`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.options.mergeOneOption) throw if there are multiple definitions of the same `mkOverride` priority, regardless of whether they have different `mkOrder` priorities?

It sounds like what we want here is a merge function that asserts each definition has a unique `mkOrder` priority? Not in scope for this PR, but should probably be reflected in the comment.

EDIT: Ah, I see. You were saying the _ideal_ merge function would reject multiple definitions with matching `mkOrder` priorities. I misread that as saying we use `mergeOneOption` to reject multiple definitions of the same priority.
