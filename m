From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetebase: init at 0.5.6
Date: Tue, 09 Jan 2024 16:50:38 +0000
Message-ID: <261255.rc1446350033@nixpkgs.nixlore.dev>
In-Reply-To: <261255.patch.42cfdd97df6d@nixpkgs.nixlore.dev>
References: <261255@nixpkgs.nixlore.dev> <261255.patch.42cfdd97df6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261255#discussion_r1446350033
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-cXuOKfyMdk+YzDi0G8i44dyBRf4Ez5+AlCKG43BTSSU=";
> +  };
> +
> +  cargoHash = "sha256-GUNj5GrY04CXnej3WDKZmW4EeJhoCl2blHSDfEkQKtE=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];

```suggestion
  buildInputs = [ openssl ]
    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
```
Should hopefully be enough to fix the darwin build: https://github.com/NixOS/nixpkgs/pull/261255/checks?check_run_id=17870829145
