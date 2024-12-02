From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 23:05:41 +0000
Message-ID: <361114.rc1866746687@nixpkgs.nixlore.dev>
In-Reply-To: <361114.r2474102193@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev> <361114.r2474102193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#discussion_r1866746687
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writable-dir-wrapper/default.nix b/pkgs/build-support/writable-dir-wrapper/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +
> +  : Set of options for the wrapper.
> +
> +    `name` (String)
> +
> +    : File name of the wrapper.
> +
> +   `version` (String, _optional_)

A lot of the code paths for this argument also feel...weird. I'm assuming it's for some of the games mentioned above, but I'm not sure how applicable it is to anything else really ~~although that's probably not a good argument as this helper is already pretty niche lol~~. It's logic could be reimplemented decently easy by derivations that need it rather than always here

Regardless, this should also probably be renamed to something like `packageVersion`, as using a regular `version` argument like this leads me to believe I'm editing the version of the script itself, which isn't super cool
