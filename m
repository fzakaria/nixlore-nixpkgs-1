From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelpwnr: init at untable-2023-12-30, pixelpwner-server: init at 2024-03-13
Date: Tue, 04 Jun 2024 14:33:05 +0000
Message-ID: <314867.rc1626127724@nixpkgs.nixlore.dev>
In-Reply-To: <314867.patch.6af83985dbd9@nixpkgs.nixlore.dev>
References: <314867@nixpkgs.nixlore.dev> <314867.patch.6af83985dbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314867#discussion_r1626127724
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelpwnr/package.nix b/pkgs/by-name/pi/pixelpwnr/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "timvisee";
> +    repo = "pixelpwnr";
> +    rev = "38ce0f0c43b5072e35c19048dbe12301614f25ca";
> +    hash = "sha256-feSrwo8ey9+/gU12QmuBLlqGeWXK23ouZkVYzGPli2E=";
> +  };
> +
> +  cargoHash = "sha256-n2lUpzb8yQRBXuT5lF276XAHc95G0WzGny9H4IOO8Ng=";

Add an update script to make automated updating easier.

```suggestion
  cargoHash = "sha256-n2lUpzb8yQRBXuT5lF276XAHc95G0WzGny9H4IOO8Ng=";

  passthru.updateScript = unstableGitUpdater { };
```
