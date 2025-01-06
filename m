From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Mon, 06 Jan 2025 12:49:35 +0000
Message-ID: <366194.rc1904113851@nixpkgs.nixlore.dev>
In-Reply-To: <366194.rc1900775748@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.rc1900775748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1904113851
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstreetmap-carto/package.nix b/pkgs/by-name/op/openstreetmap-carto/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    {
> +      inherit url;
> +      archive = fetchurl {
> +        url = "https://web.archive.org/web/${archive_time}/${url}";
> +        inherit hash;
> +      };
> +    };
> +  simplified_water_polygons = mkArchive {

My goal was to make this script as reproducible as possible, no matter if it's called in the NixOS test or on a users system. I'm in favor of keeping it this way.
