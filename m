From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: init at 0.16.0
Date: Sat, 03 Aug 2024 12:54:31 +0000
Message-ID: <267239.rc1702753537@nixpkgs.nixlore.dev>
In-Reply-To: <267239.rc1700504251@nixpkgs.nixlore.dev>
References: <267239@nixpkgs.nixlore.dev> <267239.rc1700504251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267239#discussion_r1702753537
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  '');
> +in
> +
> +rustPlatform.buildRustPackage {
> +  pname = "veloren";
> +  inherit src version;
> +
> +  cargoLock.lockFile = ./Cargo.lock;

This is input from derivation, and isn't allowed on ofborg and hydra.
