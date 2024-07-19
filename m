From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.network: first/last and next addresses in a network
Date: Fri, 19 Jul 2024 22:03:25 +0000
Message-ID: <322004.rc1685040865@nixpkgs.nixlore.dev>
In-Reply-To: <322004.rc1667695335@nixpkgs.nixlore.dev>
References: <322004@nixpkgs.nixlore.dev> <322004.rc1667695335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322004#discussion_r1685040865
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      }
> +      ```
> +
> +      # Arguments
> +
> +      - [addr] An IPv6 address with optional prefix length.
> +    */
> +    fromString =

I guess that's fair, esp. since if we implement it correctly the values are lazily evaluated, which means it doesn't really increase the cost. But I still think we should expose the function to end users because it's more ergonomic to call `lib.ipv6.lastAddress "f00::c0ffee/64"` vs `(lib.ipv6.fromString "f00::c0ffee/64").lastAddress`. There will also be functions in the future that aren't really incorporatable into `fromString`, for example imagine something like `lib.ipv6.arithmetic "f00::c0ffee/64" (-50)`
