From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: init at 2.1.2
Date: Fri, 25 Oct 2024 21:56:33 +0000
Message-ID: <347160.rc1817406831@nixpkgs.nixlore.dev>
In-Reply-To: <347160.patch.7367fb0f47cb@nixpkgs.nixlore.dev>
References: <347160@nixpkgs.nixlore.dev> <347160.patch.7367fb0f47cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347160#discussion_r1817406831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq/package.nix b/pkgs/by-name/bi/bisq/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +    install -D -m 777 ${bisq-launcher "-Dglass.gtk.uiScale=2.0"} $out/bin/${pname}-hidpi
> +    substituteAllInPlace $out/bin/${pname}-hidpi
> +
> +    for n in 16 24 32 48 64 96 128 256; do
> +      size=$n"x"$n
> +      magick convert opt/${pname}/lib/Bisq2.png -resize $size ${pname}.png
> +      install -Dm644 -t $out/share/icons/hicolor/$size/apps ${pname}.png

Please replace pname by the literal string https://github.com/NixOS/nixpkgs/issues/277994
