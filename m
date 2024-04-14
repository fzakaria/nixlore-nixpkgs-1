From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiddify-next: init at 1.1.1
Date: Sun, 14 Apr 2024 06:34:44 +0000
Message-ID: <303085.rc1564504584@nixpkgs.nixlore.dev>
In-Reply-To: <303085.patch.32b565fabbf5@nixpkgs.nixlore.dev>
References: <303085@nixpkgs.nixlore.dev> <303085.patch.32b565fabbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303085#discussion_r1564504584
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-next/package.nix b/pkgs/by-name/hi/hiddify-next/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +  hiddify = appimageTools.wrapType2 {
> +    inherit pname version src;
> +
> +    extraPkgs = pkgs: with pkgs; [ libepoxy ];
> +  };
> +in
> +stdenv.mkDerivation rec {

Not needed to open another derivation. See example: https://github.com/NixOS/nixpkgs/blob/efcd11b433edce0b444180e23bcd66f964050dd9/pkgs/by-name/ja/jan/package.nix
