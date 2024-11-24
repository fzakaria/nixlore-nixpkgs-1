From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rucola: init at 0.4.1
Date: Sun, 24 Nov 2024 08:16:53 +0000
Message-ID: <341286.rc1855391861@nixpkgs.nixlore.dev>
In-Reply-To: <341286.patch.d9b684cda479@nixpkgs.nixlore.dev>
References: <341286@nixpkgs.nixlore.dev> <341286.patch.d9b684cda479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341286#discussion_r1855391861
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rucola/package.nix b/pkgs/by-name/ru/rucola/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      oniguruma
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin (
> +      with darwin.apple_sdk.frameworks;
> +      [
> +        CoreServices
> +        SystemConfiguration
> +      ]

```suggestion
      [
        apple_sdk_11
        (darwinMinVersionHook "10.13")
      ]
```
