From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Fri, 27 Dec 2024 06:17:23 +0000
Message-ID: <368017.rc1898290958@nixpkgs.nixlore.dev>
In-Reply-To: <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898290958
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    owner = "ShadowBlip";
> +    repo = "OpenGamepadUI";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-741itXn39MxVMTNN9Azx2n5L1PRo5UsRsm6JSeY9nSI=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    src = finalAttrs.src;

Nit
```suggestion
    inherit (finalAttrs) src;
```
