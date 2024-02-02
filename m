From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types.unique: Check inner type deeply
Date: Fri, 02 Feb 2024 17:33:17 +0000
Message-ID: <284512.rc1476459692@nixpkgs.nixlore.dev>
In-Reply-To: <284512.rc1475255437@nixpkgs.nixlore.dev>
References: <284512@nixpkgs.nixlore.dev> <284512.rc1475255437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284512#discussion_r1476459692
X-GitHub-Login: infinisil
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

Fair, just felt a bit like that, but I don't really mind that. Though I do like the simplicity of the suggestion still :)
