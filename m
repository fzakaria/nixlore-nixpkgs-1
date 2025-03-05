From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Wed, 05 Mar 2025 04:13:01 +0000
Message-ID: <386060.rc1980659734@nixpkgs.nixlore.dev>
In-Reply-To: <386060.patch.f6128c605016@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev> <386060.patch.f6128c605016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#discussion_r1980659734
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/default.nix b/nixos/tests/incus/default.nix
> @@ -44,6 +44,12 @@ in
> [...]
> -    storageLvm = true;
> +    storageZfs = true;
> +  };
> +
> +  appArmor = incusTest {
> +    inherit lts pkgs system;
> +    appArmor = true;
> +    instanceContainer = true;

Let's reduce the scope a bit more and disable legacy init for now. `initLegacy = false;` will also make the tests quicker by reducing the number of nixos instances.
