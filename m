From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 31 May 2025 17:38:30 +0000
Message-ID: <391544.rc2118101589@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2118101589
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1143,6 +1151,30 @@ let
> [...]
> +    ensureMergedValueEnvelope =
> +      v:
> +      if attrNames v == attrNames defaultCheckedAndMerged then
> +        v
> +      else
> +        throw "Invalid 'type.merge.v2' of type: '${type.name}' must return exactly the following attributes: ${builtins.toJSON (attrNames defaultCheckedAndMerged)} but got ${builtins.toJSON (attrNames v)}";
> +
> +    defaultCheckedAndMerged = {

I thought this one was about overriding for a second. I'd inline this. Also reduces the in-memory size of the closure fwiw.
