From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 09 Apr 2024 16:18:31 +0000
Message-ID: <299409.rc1557941958@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1557941958
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,220 @@
> [...]
> +      - If the argument is less than zero.
> +      - If the argument is greater than or equal to 2^32.
> +    */
> +    _encode =
> +      num:
> +      if num < 0 then
> +        throw "lib.network.ipv4._encode: ${toString num} cannot be encoded into an IPv4 address."
> +      else if num > 4294967295 then

```suggestion
      # ipv4 only has 4*8 = 32 bits, so 2^32 addresses
      else if num >= 4294967296 then
```
