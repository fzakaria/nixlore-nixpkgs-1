From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ciscoPacketTracer8: fix script modules
Date: Fri, 22 Nov 2024 20:42:20 +0000
Message-ID: <356289.c2494762264@nixpkgs.nixlore.dev>
In-Reply-To: <356289@nixpkgs.nixlore.dev>
References: <356289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356289#issuecomment-2494762264
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Minor complaint but the way the `-unwrapped` package is currently defined makes it kinda hard to override the source; what if i do not want to use the stateful/non-reproducible `prefetch-url`?
> 
> the only thing i was able to come up with is
> 
>     * copy the `ciscoPacketTracer8` derivation into my repo
> 
>     * call `callPackage` on it and override `requireFile` with `fetchurl` (hacky~)
> 
> 
> ```nix
> ciscoPacketTracer8' = (callPackage ./ciscoPacketTracer8.nix {
>   requireFile = _: fetchurl {
>     url = "https://.../cisco/Packet_Tracer822_amd64_signed.deb";
>     sha256 = "6cd2b8891df92d2cad8b6fdc47480fc089de085c4f3fe95eb80d5450a2a7f72d";
>   };
> });
> ```

Thanks for feedback! I'm not sure what's the best way to allow overriding, wrapping `unwrapped` and `fhs-env` with a function that takes in `src` should do the job but its a bit ugly, what do you think? (I intentionally didn't format the file to make the diff easier to read, here is that: https://github.com/NixOS/nixpkgs/pull/356289/commits/26471410b63ed3ce3e69661e85d5d30cf8e84327)

Edit: what about putting `packetTracerSource ? null` at the top (next to `version ? "8.2.2`)? Then later using the provided `packetTracerSource` as a `src` if not null, otherwise the already defined `requireFile` (https://github.com/NixOS/nixpkgs/pull/356289/commits/a1ee67c96c0a383e200eed81195164c8f9a83980).
