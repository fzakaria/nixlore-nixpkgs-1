From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Update_code-cursor_to_version_0.47.9,_including?= =?utf-8?q?_new_download_URLs_and=E2=80=A6?=
Date: Wed, 26 Mar 2025 19:35:15 +0000
Message-ID: <393308.rc2014886164@nixpkgs.nixlore.dev>
In-Reply-To: <393308.patch.e8869689518d@nixpkgs.nixlore.dev>
References: <393308@nixpkgs.nixlore.dev> <393308.patch.e8869689518d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393308#discussion_r2014886164
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -9,26 +9,26 @@
> [...]
> -      hash = "sha256-8OUlPuPNgqbGe2x7gG+m3n3u6UDvgnVekkjJ08pVORs=";
> +      url = "https://downloads.cursor.com/production/b6fb41b5f36bda05cab7109606e7404a65d1ff32/linux/arm64/Cursor-0.47.9-aarch64.AppImage";
> +      hash = "sha256-OhaKujLXt06DL43fY5vRaGZe3p8Y1mt22y5OrzM3mMk=";
>      };
>      x86_64-darwin = fetchurl {
> -      url = "https://download.todesktop.com/230313mzl4w4u92/Cursor%200.45.14%20-%20Build%20250219jnihavxsz-x64.dmg";
> -      hash = "sha256-NyDY74PZjSjpuTSVaO/l9adPcLX1kytyrFGQjJ/8WcQ=";
> +      url = "https://downloads.cursor.com/production/82ef0f61c01d079d1b7e5ab04d88499d5af500e3/darwin/x64/Cursor-darwin-x64.dmg";

Thank you for this.

Unfortunately, cursor is making this impossible.

b6fb41b5f36bda05cab7109606e7404a65d1ff32 is 0.47.9 (the Linux builds)
82ef0f61c01d079d1b7e5ab04d88499d5af500e3 is 0.47.8 (the Darwin builds)

Nix publishes the whole update at a single version.

I have a new PR in the works and can ship when they get everything at the same version. (The installPhase logic also needs to change as the AppImage files have a different structure.)
