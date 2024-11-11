From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: init at 1.7.0
Date: Mon, 11 Nov 2024 18:56:28 +0000
Message-ID: <354645.rc1837080260@nixpkgs.nixlore.dev>
In-Reply-To: <354645.rc1836727324@nixpkgs.nixlore.dev>
References: <354645@nixpkgs.nixlore.dev> <354645.rc1836727324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354645#discussion_r1837080260
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      Security
> +      SystemConfiguration
> +    ]
> +  );
> +
> +  # Tests will parse the symbols, but the library name is hardcoded to librpm_sequoia.so
> +  # which is invalid on darwin.
> +  doCheck = !stdenv.hostPlatform.isDarwin;

I tried that, but this is a bit more complicated. The output of objdump seems to be different enough to throw the parser off completely.
