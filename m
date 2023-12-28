From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/modules: A round of assorted performance improvements
Date: Thu, 28 Dec 2023 13:39:39 +0000
Message-ID: <273737.rc1437674425@nixpkgs.nixlore.dev>
In-Reply-To: <273737.patch.4b50c32ea4f5@nixpkgs.nixlore.dev>
References: <273737@nixpkgs.nixlore.dev> <273737.patch.4b50c32ea4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273737#discussion_r1437674425
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -817,28 +817,25 @@ let
>        };
>  
>    # Merge definitions of a value of a given type.
> -  mergeDefinitions = loc: type: defs: rec {

The ofborg Evaluation Performance Report shows a slight increase in heap allocations, and it seems that this `rec` may have saved some.
The new `let` adds another `Env`, and it's unlikely to be released because of, say, the `isDefined` closure and the fact that references to options are often retained.
