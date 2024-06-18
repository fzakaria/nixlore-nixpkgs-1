From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Tue, 18 Jun 2024 20:00:32 +0000
Message-ID: <318712.rc1644981937@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1644981937
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +      Normalize an IPv6 address by removing the "::" compressions and padding
> +      them with the necessary number of zeros to create the correct address. Converts
> +      an address from the string to the list of strings which then can be parsed using
> +      `_parseNormalized`. Throws an error when the address is malformed.
> +
> +      # Type: String -> [ String ]
> +    */
> +    _normalizeIpv6 =

```suggestion
    _normalizeIp =
```
This is already defined in the ipv6 scope, so I think it's preferable to have:
```nix
lib.network.ipv6._normalizeIp
```
over
```nix
lib.network.ipv6._normalizeIpv6
```
