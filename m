From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Mon, 13 May 2024 17:08:08 +0000
Message-ID: <299409.rc1598791719@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1557987082@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1557987082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1598791719
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,220 @@
> [...]
> +      ```
> +
> +      # Arguments
> +
> +      - [address] An IPv4 address.
> +      - [prefixLength] A prefix length.
> +    */
> +    _parse = address: prefixLength: {

> I don't understand what the intent of passing `"lib.network.ipv4.someFunction"` and how it would be used in the function.

AFAICT, it seems to be for error messages to only mention public functions (`fromCidrString`) instead of private ones (`_parseCIDR`). Using these, we can make sure users only get messages about the API of the library, and not implementation details.

_c.f._
> the public `fromCidrString` function can call `_parseCIDR "lib.network.ipv4.fromCidrString"`
