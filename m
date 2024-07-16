From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] talecast: init at 0.1.39
Date: Tue, 16 Jul 2024 09:27:39 +0000
Message-ID: <321113.rc1679063341@nixpkgs.nixlore.dev>
In-Reply-To: <321113.patch.f16cfed8251c@nixpkgs.nixlore.dev>
References: <321113@nixpkgs.nixlore.dev> <321113.patch.f16cfed8251c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321113#discussion_r1679063341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talecast/package.nix b/pkgs/by-name/ta/talecast/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-RwB+X+i3CEcTyKac81he9/cT2aQ4M7AqgqSDBEvhFJU=";
> +  };
> +
> +  cargoHash = "sha256-mIzrYlAqHYrK2bb/ZUzqIwhPJKcTQpNpqijpEuwLc5A=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];

```suggestion

  buildInputs = [ openssl ]
    + lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
```
