From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 09 Apr 2024 16:45:01 +0000
Message-ID: <299409.rc1557988673@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1557988673
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,220 @@
> [...]
> +      # Throws
> +
> +      - If the argument is less than zero.
> +      - If the argument is greater than or equal to 2^32.
> +    */
> +    _encode =
> +      num:
> +      if num < 0 then

With the `_parseCIDR` approach detailed above, this function won't have to check bounds anymore, since you can internally guarantee it won't be called with invalid arguments.
