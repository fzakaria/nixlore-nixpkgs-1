From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Sat, 15 Feb 2025 00:23:01 +0000
Message-ID: <373287.rc1956945104@nixpkgs.nixlore.dev>
In-Reply-To: <373287.patch.6d7f6a92cc58@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev> <373287.patch.6d7f6a92cc58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#discussion_r1956945104
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -566,21 +566,42 @@ rec {
> [...]
> +      inStore = true;
>      };
>  
> +    pathWith = {
> +      inStore ? null,
> +      absolute ? null,
> +    }:
> +      throwIf (inStore != null && absolute != null && inStore && !absolute) "In pathWith, inStore means the path must be absolute" mkOptionType {

Can't we just write 'inStore == true && absolute == false' ?
