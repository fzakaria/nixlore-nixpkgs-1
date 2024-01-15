From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/modules: A round of assorted performance improvements
Date: Mon, 15 Jan 2024 19:32:59 +0000
Message-ID: <273737.rc1452695953@nixpkgs.nixlore.dev>
In-Reply-To: <273737.patch.4b50c32ea4f5@nixpkgs.nixlore.dev>
References: <273737@nixpkgs.nixlore.dev> <273737.patch.4b50c32ea4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273737#discussion_r1452695953
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1329,7 +1332,6 @@ private //
>      doRename
>      evalModules
>      filterOverrides
> -    filterOverrides'

This commit changes the interface of this effectively public function, and not exposing the symbol doesn't address that. Instead you can introduce a new internal `filterOverridesInternal`, while moving `filterOverrides'` to the `private` list above (so that we can deprecate it in the future).
