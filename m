From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Mon, 13 May 2024 20:08:03 +0000
Message-ID: <299409.rc1599025691@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1599023758@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1599023758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1599025691
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,149 @@
> [...]
> +    */
> +    _parse = address: prefixLength: {
> +      cidr = concatStringsSep "/" [
> +        address
> +        prefixLength
> +      ];
> +      inherit address prefixLength;
> +    };

This also reminds me that a type in the module system would be nice (for later perhaps).
It could parse both stringly definitions and pass through `_type`-ed definitions.
