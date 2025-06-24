From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pop-wallpapers:_1.0.5_=E2=86=92_1.0.5-unstable-?= =?utf-8?q?2025-06-24?=
Date: Tue, 24 Jun 2025 17:53:10 +0000
Message-ID: <419142.rc2164586933@nixpkgs.nixlore.dev>
In-Reply-To: <419142.patch.74a55427badc@nixpkgs.nixlore.dev>
References: <419142@nixpkgs.nixlore.dev> <419142.patch.74a55427badc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419142#discussion_r2164586933
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pop-wallpapers/package.nix b/pkgs/by-name/po/pop-wallpapers/package.nix
> @@ -3,25 +3,32 @@
> [...]
> -    hash = "sha256-JST5Rt4Ec1lRu62PUt98S2G1vKthAyOSpyCpuCnkGmw=";
> +    rev = "20a9fdd1ed86aadfbbfcd55dc3d2d9eb8ae28e15";
> +    hash = "sha256-GUXxy+zRdBCsvWW9ytJZUHSw6rGc3uNTjNIsiK3l+zA=";
>    };
>  
> +  # Future-proofs calls to imagemagick's convert feature
> +  postPatch = ''
> +    substituteInPlace Makefile --replace-fail "convert" "magick"

Not sure if you've upstreamed this yet but this is also probably worth doing.
