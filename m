From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Cut off virtualisation.vmVariant.virtualisation.vmVariant
Date: Thu, 20 Mar 2025 14:12:03 +0000
Message-ID: <390717.rc2005738929@nixpkgs.nixlore.dev>
In-Reply-To: <390717@nixpkgs.nixlore.dev>
References: <390717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390717#discussion_r2005738929
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -833,6 +833,16 @@ in {
> [...]
> +      (pkgs.nixos { nixpkgs.hostPlatform = pkgs.stdenv.hostPlatform; })
> +      .config.virtualisation.vmVariant.system.build.vm;
> +  };
> +  nixos-rebuild-build-vm-with-bootloader-image-script = callTest {
> +    test =
> +      (pkgs.nixos { nixpkgs.hostPlatform = pkgs.stdenv.hostPlatform; })
> +      .config.virtualisation.vmVariantWithBootLoader.system.build.vmWithBootLoader;
> +  };

Since #391021 has been merged these seem extraneous.
