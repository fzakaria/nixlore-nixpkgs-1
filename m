From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connectorx: init at 0.4.1
Date: Thu, 22 Aug 2024 14:29:14 +0000
Message-ID: <312884.rc1727171165@nixpkgs.nixlore.dev>
In-Reply-To: <312884.patch.daa7ca66e663@nixpkgs.nixlore.dev>
References: <312884@nixpkgs.nixlore.dev> <312884.patch.daa7ca66e663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312884#discussion_r1727171165
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connectorx/default.nix b/pkgs/development/python-modules/connectorx/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    OPENSSL_DIR = "${lib.getDev openssl}";
> +  };
> +
> +  nativeBuildInputs = [
> +    krb5 # needed for `krb5-config` during libgssapi-sys
> +
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook

`maturinBuildHook` should go to `build-system`.
