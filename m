From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartcat: init at 1.3.0
Date: Thu, 20 Jun 2024 12:04:09 +0000
Message-ID: <320821.rc1647466981@nixpkgs.nixlore.dev>
In-Reply-To: <320821.patch.97151c421304@nixpkgs.nixlore.dev>
References: <320821@nixpkgs.nixlore.dev> <320821.patch.97151c421304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320821#discussion_r1647466981
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartcat/package.nix b/pkgs/by-name/sm/smartcat/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    libX11
> +  ];

```suggestion
  ]
  ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.AppKit
    darwin.apple_sdk.frameworks.Security
    darwin.apple_sdk.frameworks.SystemConfiguration
  ];
```

(dependencies from `nix-init`, so these might be superfluous or insufficient)

and ofc args list at the top of the file needs to be updated to include `darwin` and `stdenv`
