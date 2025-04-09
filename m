From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Wed, 09 Apr 2025 12:12:32 +0000
Message-ID: <334680.rc2035235943@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r2035235943
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/record.nix b/lib/types/record.nix
> @@ -0,0 +1,116 @@
> [...]
> +  inherit (lib.strings)
> +    escapeNixIdentifier
> +    ;
> +
> +  record =
> +    {
> +      fields ? { },
> +      freeformType ? null,

The freeform type applies at the root of a submodule / configuration, whereas this one applies to individual field values; not the attribute set containing them. I think that's a significant difference that should be reflected in the name. I think it was `wildcardType`.
