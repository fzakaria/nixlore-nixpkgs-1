From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Sun, 19 Jan 2025 14:37:37 +0000
Message-ID: <366194.rc1921568916@nixpkgs.nixlore.dev>
In-Reply-To: <366194.rc1918768190@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.rc1918768190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1921568916
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstreetmap-carto/package.nix b/pkgs/by-name/op/openstreetmap-carto/package.nix
> @@ -0,0 +1,211 @@
> [...]
> +        "${noto-fonts}/share/fonts/noto"
> +        "${hanazono}/share/fonts/truetype"
> +      ];
> +    };
> +
> +    # The original get-fonts.sh is currently broken, see https://github.com/gravitystorm/openstreetmap-carto/issues/5013
> +    # This original script also does not aim to be reproducible. It does not do any commit pinning or checksumming.
> +    get-fonts = writeShellApplication {

Thanks for that insight. I didn't know it was possible to patch the OSM style to depend directly on the fonts. I thought you needed to pass the fonts to the rendering software separately (such as Nik4 or renderd).

I removed the script.
