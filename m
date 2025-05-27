From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Tue, 27 May 2025 11:17:54 +0000
Message-ID: <410674.rc2108916715@nixpkgs.nixlore.dev>
In-Reply-To: <410674.patch.c3e984041f4a@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev> <410674.patch.c3e984041f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#discussion_r2108916715
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
> @@ -10,26 +10,41 @@
> [...]
> +  ];
> +
> +  buildInputs =
> +    [
> +    ]
> +    ++ lib.optionals (selinuxSupport && stdenv.hostPlatform.isLinux) [
> +      libselinux
> +    ];

```suggestion
  buildInputs = lib.optionals (selinuxSupport && stdenv.hostPlatform.isLinux) [
    libselinux
  ];
```
