From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.5.1 -> 0.5.2
Date: Tue, 19 Nov 2024 03:19:19 +0000
Message-ID: <356353.rc1847583497@nixpkgs.nixlore.dev>
In-Reply-To: <356353.rc1847566966@nixpkgs.nixlore.dev>
References: <356353@nixpkgs.nixlore.dev> <356353.rc1847566966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356353#discussion_r1847583497
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
> @@ -11,29 +11,22 @@
> [...]
> -      "curve25519-dalek-4.1.3" = "sha256-bPh7eEgcZnq9C3wmSnnYv0C4aAP+7pnwk9Io29GrI4A=";
> -      "presage-0.6.2" = "sha256-t9t8ecPtefI/jYlk+Ul8WdgH26VJIkfMptbKxprekS0=";
> -      "qr2term-0.3.1" = "sha256-U8YLouVZTtDwsvzZiO6YB4Pe75RXGkZXOxHCQcCOyT8=";
> -    };
> -  };
> +  useFetchCargoVendor = true;
> +
> +  cargoHash = "sha256-YeRrd2ybCTVAu7EyAZg82eqUP9wvsA8GArdn0oY1eMg=";

> Hmm... after this change, my device makes following error
> 
> ```
> > nix build .#gurk-rs                                                                                   
> error: hash mismatch in fixed-output derivation '/nix/store/r0zm2wwh4q3l1rj9jaj8fcgfq0qg2kn8-gurk-rs-0.5.2-vendor-staging.drv':
>          specified: sha256-jTZ2wJPXj3nU7GVTfne64eSra+JuKhNryCtRZMKOE44=
>             got:    sha256-YeRrd2ybCTVAu7EyAZg82eqUP9wvsA8GArdn0oY1eMg=
> error: 1 dependencies of derivation '/nix/store/g22vkfpbqhyhmksdn4af54j5a8k31cl9-gurk-rs-0.5.2-vendor.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/4jcn8nscxrfr6hblszm0zrjf1fmvkbs0-gurk-rs-0.5.2.drv' failed to build
> ```

Well, that's super weird... I was wondering if something changed upstream in past few days but didn't seem like it... but, even more confusing if you're seeing a different hash than on my end. I had 4 different devices build it, too.
