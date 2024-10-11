From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-chain: init at 0-unstable-2024-08-09
Date: Fri, 11 Oct 2024 16:25:56 +0000
Message-ID: <342850.rc1797185982@nixpkgs.nixlore.dev>
In-Reply-To: <342850.patch.d7bc62a1c4e8@nixpkgs.nixlore.dev>
References: <342850@nixpkgs.nixlore.dev> <342850.patch.d7bc62a1c4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342850#discussion_r1797185982
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-wQZXixg7mCBUo18z/WCkTWW3R0j2jxs8t1yaQzY3Eu4=";
> +  };
> +
> +  cargoHash = "sha256-pRxOrlDgfSpUBY2WKfoIH9ngLzb2noiLqxA3/6s+mRw=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];

```suggestion
  buildInputs =
    [ openssl ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin (
      with darwin.apple_sdk.frameworks;
      [
        Security
      ]
    );
```
