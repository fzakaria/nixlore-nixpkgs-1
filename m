From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 02 Apr 2024 18:56:11 +0000
Message-ID: <299409.rc1548417832@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1546664474@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1546664474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1548417832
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

> Should we be concerned about performance soon?

Not sure we need to be terribly concerned about performance. For IPv4, the largest this should see is `2^8`. For IPv6, I think we will need another method of encoding addresses.
