From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m1-terraform-provider-helper: init at 0.9.0
Date: Fri, 13 Dec 2024 09:08:49 +0000
Message-ID: <364608.rc1883600473@nixpkgs.nixlore.dev>
In-Reply-To: <364608.patch.d5aac2c3c2a7@nixpkgs.nixlore.dev>
References: <364608@nixpkgs.nixlore.dev> <364608.patch.d5aac2c3c2a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364608#discussion_r1883600473
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1-terraform-provider-helper/package.nix b/pkgs/by-name/m1/m1-terraform-provider-helper/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    make build-release VERSION=$version
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp dist/release/m1-terraform-provider-helper $out/bin/
> +  '';
> +

Consider adding `passthru.updateScript = nix-update-script { };` as it will allow automatic update PRs by the bot when new releases ahppen.
