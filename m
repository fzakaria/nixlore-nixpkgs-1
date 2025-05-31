From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 31 May 2025 17:35:14 +0000
Message-ID: <391544.rc2118100487@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2118100487
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1143,6 +1151,30 @@ let
>          throw
>            "The option `${showOption loc}' was accessed but has no value defined. Try setting the option.";
>  
> +    ensureMergedValueEnvelope =
> +      v:
> +      if attrNames v == attrNames defaultCheckedAndMerged then

This may be an expensive way to perform this check, which is only relevant for power users, so to speak.
Another way to do it is to run it through functions like `{ value, headError }: ...` as part of normal processing, with a comment that the checking is intentional.
