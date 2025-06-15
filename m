From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openinfraquote: init at 1.10.0
Date: Sun, 15 Jun 2025 20:19:18 +0000
Message-ID: <408563.rc2148815902@nixpkgs.nixlore.dev>
In-Reply-To: <408563.patch.0b85c9cc8cbe@nixpkgs.nixlore.dev>
References: <408563@nixpkgs.nixlore.dev> <408563.patch.0b85c9cc8cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408563#discussion_r2148815902
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openinfraquote/package.nix b/pkgs/by-name/op/openinfraquote/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +      suffix = selectSystem {
> +        aarch64-linux = "linux-arm64";
> +        x86_64-darwin = "darwin-amd64";
> +        x86_64-linux = "linux-amd64";
> +      };
> +      hash = selectSystem {
> +        aarch64-linux = "sha256-u1SnjhyPP0Wj6P12Ns19K2yVIN+9Il5eYeXPOtXYHFc=";

hmmm, weird, `nix hash convert --hash-algo sha256 $(nix-prefetch-url --unpack https://github.com/terrateamio/openinfraquote/releases/download/v1.10.0/oiq-linux-arm64-v1.10.0.tar.gz)` is giving me this.
