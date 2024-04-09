From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 09 Apr 2024 16:14:50 +0000
Message-ID: <299409.rc1557935361@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1546664474@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1546664474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1557935361
X-GitHub-Login: infinisil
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

I like Robert's second suggestion the most. I don't think we need to split this off into a separate public function for now, at least until we have more use cases for such a function. I haven't looked myself though, there may already be more use cases, in which case I definitely wouldn't complain about a separate PR for that, but my preference is to not bother for now :)
