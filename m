From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: fix cross compilation
Date: Wed, 13 Nov 2024 13:18:21 +0000
Message-ID: <354886.rc1840256084@nixpkgs.nixlore.dev>
In-Reply-To: <354886.rc1839748178@nixpkgs.nixlore.dev>
References: <354886@nixpkgs.nixlore.dev> <354886.rc1839748178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354886#discussion_r1840256084
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
> @@ -33,17 +33,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      gtk-doc
> +      libxslt
> +      pkg-config
> +      python3Packages.python
> +    ]
> +    ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +      python3Packages.pythonImportsCheckHook
> +    ];

yes! well, `nativeInstallCheckInputs`, good catch
