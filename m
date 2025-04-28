From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbdev: init at 2024-12-13
Date: Mon, 28 Apr 2025 09:15:02 +0000
Message-ID: <334750.rc2063255804@nixpkgs.nixlore.dev>
In-Reply-To: <334750.patch.cf54be2753cd@nixpkgs.nixlore.dev>
References: <334750@nixpkgs.nixlore.dev> <334750.patch.cf54be2753cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334750#discussion_r2063255804
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbdev/package.nix b/pkgs/by-name/db/dbdev/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  # Needed to get openssl-sys to use pkg-config.
> +  env.OPENSSL_NO_VENDOR = 1;
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];

```suggestion
  ];
```

I read in a different pr a comment by @FliegendeWurst about not needing these anymore for apple-sdk.
