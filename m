From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: init at 0.23.0
Date: Sun, 01 Dec 2024 03:02:12 +0000
Message-ID: <360354.rc1864714519@nixpkgs.nixlore.dev>
In-Reply-To: <360354.patch.65350680a0b8@nixpkgs.nixlore.dev>
References: <360354@nixpkgs.nixlore.dev> <360354.patch.65350680a0b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360354#discussion_r1864714519
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    nodejs
> +    npmHooks.npmConfigHook
> +    pkg-config
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs =
> +    [ openssl ]

```suggestion
    [ openssl ]
      ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11
```
Fixes the [build error](https://logs.ofborg.org/?key=nixos/nixpkgs.360354&attempt_id=4702ae85-716f-45c8-b1d3-2c1188593fed) on x86_64-darwin
