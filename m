From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/modules: A round of assorted performance improvements
Date: Mon, 15 Jan 2024 19:35:07 +0000
Message-ID: <273737.rc1452696968@nixpkgs.nixlore.dev>
In-Reply-To: <273737.patch.4b50c32ea4f5@nixpkgs.nixlore.dev>
References: <273737@nixpkgs.nixlore.dev> <273737.patch.4b50c32ea4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273737#discussion_r1452696968
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -855,11 +855,7 @@ let
>        else {};
>  
>    in {
> -    inherit defsFinal mergedValue isDefined optionalValue;
> -    defsFinal' = {
> -      inherit highestPrio;
> -      values = defsFinal;
> -    };

Same for this commit, it changes the interface of the effectively public function `mergeDefinitions`. A separate `mergeDefinitionsInternal` or so would be needed.
