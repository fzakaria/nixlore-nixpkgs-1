From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Fri, 14 Mar 2025 17:54:34 +0000
Message-ID: <389071.rc1996027468@nixpkgs.nixlore.dev>
In-Reply-To: <389071.patch.d130adb903d1@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.patch.d130adb903d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r1996027468
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bookstack/package.nix b/pkgs/by-name/bo/bookstack/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-VFGCV8g6ph3TckpJQMk0g/F256Mz0t0VFW52jzBfmm0=";
> +
> +  passthru = {
> +    phpPackage = php;
> +    tests = nixosTests.bookstack;
> +    updateScript = nix-update-script { };

When you have a composer.lock in a repo it's not necessary to add updateScript as it's already added by the builder https://github.com/NixOS/nixpkgs/blob/9a151383e21aa90de05d246e3c9e6587e0f36ecc/pkgs/build-support/php/builders/v2/build-composer-project.nix#L108
