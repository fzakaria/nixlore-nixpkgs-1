From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 09 Apr 2024 16:52:20 +0000
Message-ID: <299409.rc1558000738@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1558000738
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,220 @@
> [...]
> +    */
> +    _parse = address: prefixLength: {
> +      cidr = concatStringsSep "/" [
> +        address
> +        prefixLength
> +      ];
> +      inherit address prefixLength;
> +      subnetMask = _prefixToSubnetMask prefixLength;

I'd be in favor of splitting `subnetMask` into a follow-up PR. It's not strictly required for the initial functionality.
