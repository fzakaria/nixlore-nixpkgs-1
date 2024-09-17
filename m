From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Tue, 17 Sep 2024 21:57:19 +0000
Message-ID: <342365.rc1764066705@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1764066705
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,262 @@
> [...]
> +  edopro-version = "40.1.4";
> +
> +  # the assets repo has a font instead
> +  font = "${noto-fonts-cjk-sans}/share/fonts/opentype/noto-cjk/NotoSansCJK-VF.otf.ttc";
> +
> +  covers_url = "";
> +  fields_url = "";
> +  pics_url = "http://images.ygoprodeck.com/images/cards/{}.jpg";

There is some risk that people's IPs get blacklisted from this: https://ygoprodeck.com/api-guide/#card-images

edopro doesn't spam image downloads *too* much, since it downloads images on demand, but just scrolling through the deck editor may hammer the API quite a bit since there is also no rate limiting.

Users *can* set a custom download URL in their configuration, at least.

This is, effectively:

> optional: card asset discussion
