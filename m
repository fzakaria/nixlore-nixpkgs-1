From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitbox-bridge: add systemd service and udev rule for linux distributions
Date: Thu, 20 Mar 2025 20:24:02 +0000
Message-ID: <391415.rc2006401426@nixpkgs.nixlore.dev>
In-Reply-To: <391415.patch.da388d364496@nixpkgs.nixlore.dev>
References: <391415@nixpkgs.nixlore.dev> <391415.patch.da388d364496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391415#discussion_r2006401426
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -34,6 +34,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      libudev-zero
>    ];
>  
> +  postInstall = lib.optionals stdenv.hostPlatform.isLinux ''

```suggestion
  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
```
