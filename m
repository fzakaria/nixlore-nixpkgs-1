From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 02 Apr 2024 17:56:30 +0000
Message-ID: <299409.rc1548325501@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1546664474@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1546664474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1548325501
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,203 @@
> [...]
> +    pow =
> +      base: exponent:
> +      if exponent < 0 then
> +        throw "lib.network.pow: Exponent cannot be negative."
> +      else if exponent == 0 then
> +        1
> +      else
> +        fold (x: y: y * base) base (range 2 exponent);

You mean something like this as a function for iterated application?

```nix
repeat = num: times: map (x: if x > 0 then num else 1) (range 1 times);

pow = foldl' mul 1 (repeat base exponent);
```

```nix
repeat 2 4
=> [2 2 2 2]
```

```nix
pow 2 4
=> 16
```

Similarly, with this approach we can get rid of the `exponent == 0` case like you did.
