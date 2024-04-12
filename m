From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Fri, 12 Apr 2024 03:52:50 +0000
Message-ID: <299409.rc1561981270@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1558005064@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1558005064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1561981270
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,220 @@
> [...]
> +      Given an IP address and prefix length, creates an attribute set of network parameters.
> +
> +      # Example
> +
> +      ```nix
> +      _parse "192.168.0.1/24"
> +      => {
> +        address = "192.168.0.1";

After thinking about it, that is a good idea. But I think this should be stored in an internal variable like `_address` with the string representation stored in `address`. The reason being that the general use case for the IP address is in it's string representation. But yeah having the internal representation as a list of ints is probably the best state to store it internally.
