From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Sat, 25 May 2024 07:07:32 +0000
Message-ID: <313490.rc1614406734@nixpkgs.nixlore.dev>
In-Reply-To: <313490.patch.f46a91f2d503@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.patch.f46a91f2d503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1614406734
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    #
> +    # [1]: https://crates.io/crates/sequoia-openpgp#user-content-intermediate-crate
> +    (if stdenv.targetPlatform.isWindows then
> +      "sequoia-openpgp/crypto-cng"
> +    else
> +      "sequoia-openpgp/crypto-nettle"
> +    )
> +  ];

Does this mean `buildInputs` shouldn't include `nettle` on Windows?
