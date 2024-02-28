From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 28 Feb 2024 22:12:31 +0000
Message-ID: <291897.rc1506727296@nixpkgs.nixlore.dev>
In-Reply-To: <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1506727296
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    hash = "sha256-iIhj38JUqd18AN/ayKMadIecMdtcFjdfs/IWNHwDzHE=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +  buildInputs = [ libftdi1 libusb1 ]
> +    ++ lib.optionals (!stdenv.isDarwin) [ pciutils ]
> +    ++ lib.optional jlinkSupport libjaylink
> +    ++ lib.optional gpioSupport libgpiod;

```suggestion
    ++ lib.optionals jlinkSupport [ libjaylink ]
    ++ lib.optionals gpioSupport [ libgpiod ];
```

Let's be consistent.
