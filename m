From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types.unique: Check inner type deeply
Date: Fri, 02 Feb 2024 15:57:17 +0000
Message-ID: <284512.rc1476241154@nixpkgs.nixlore.dev>
In-Reply-To: <284512.rc1475255437@nixpkgs.nixlore.dev>
References: <284512@nixpkgs.nixlore.dev> <284512.rc1475255437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284512#discussion_r1476241154
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -629,7 +629,7 @@ rec {
>      unique = { message }: type: mkOptionType rec {
>        name = "unique";
>        inherit (type) description descriptionClass check;
> -      merge = mergeUniqueOption { inherit message; };
> +      merge = mergeUniqueOption { inherit message; inherit (type) merge; };

I don't think there was any real layering to begin with. Options _use_ types, but types _use_ `options.nix` to implement merging.

Also I find it surprising that you object to the construction of merge functions from other merge functions.
Constructing \<x> from other \<x> is exactly what makes languages and libraries scale.
