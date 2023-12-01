From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-vibe: init at unstable 2022-12-29
Date: Fri, 01 Dec 2023 12:38:18 +0000
Message-ID: <271283.rc1412056470@nixpkgs.nixlore.dev>
In-Reply-To: <271283.patch.fac1c2e8d141@nixpkgs.nixlore.dev>
References: <271283@nixpkgs.nixlore.dev> <271283.patch.fac1c2e8d141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271283#discussion_r1412056470
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-vibe/package.nix b/pkgs/by-name/ca/cargo-vibe/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    dbus
> +    udev
> +    openssl
> +  ];

```suggestion
  buildInputs = [
    dbus
    openssl
  ] ++ lib.optionals stdenv.isLinux [ udev ]
    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ AppKit IOKit CoreBluetooth ]);
```
