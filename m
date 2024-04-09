From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 09 Apr 2024 16:44:05 +0000
Message-ID: <299409.rc1557987082@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1557987082
X-GitHub-Login: infinisil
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

This function doesn't actually do any parsing at all. Overall I think these internal functions could be refactored to this:
- `_parseIp :: String -> String -> Int`
  Example:
  ```nix
  _parseIp "lib.network.ipv4.someFunction" "12.34.56.78"
  -> 203569230
  
  _parseIp "lib.network.ipv4.someFunction "12.34.56"
  -> error: lib.network.ipv4.someFunction: IPv4 address "12.34.56" is not of the correct form
  ```
- `_parsePrefix :: String -> String -> Int`
  Example:
  ```nix
  _parsePrefix "lib.network.ipv4.someFunction" "16"
  -> 16
  
  _parsePrefix "lib.network.ipv4.someFunction" "160"
  -> error: lib.network.ipv4.someFunction: IPv4 prefix "160" is too large.
  ```
- `_parseCIDR :: String -> String -> { ip :: Int, prefix :: Int }`
  Splits and calls `_parseIp` and `_parsePrefix` underneath

At this point, the public `fromCidrString` function can call `_parseCIDR "lib.network.ipv4.fromCidrString"` to get back two integers that are _guaranteed_ to be valid. If they're not you'll get failure that also indicates that function call failed (you can add extra context to the error messages as desired).

All the internal functions for _generating_ data now don't need to do any validation themselves.
