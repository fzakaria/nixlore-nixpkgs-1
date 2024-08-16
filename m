From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: 3.07.1 -> 3.15.2
Date: Fri, 16 Aug 2024 20:58:53 +0000
Message-ID: <334459.rc1720342675@nixpkgs.nixlore.dev>
In-Reply-To: <334459@nixpkgs.nixlore.dev>
References: <334459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334459#discussion_r1720342675
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrplay/default.nix b/pkgs/applications/radio/sdrplay/default.nix
> @@ -50,7 +60,7 @@ stdenv.mkDerivation rec {
>      ln -s "$out/lib/$libName.so.$majorVersion" "$out/lib/$libName.so"
>      cp "${arch}/sdrplay_apiService" $out/bin/
>      cp -r inc/* $out/include/
> -    cp 66-mirics.rules $out/lib/udev/rules.d/
> +    cp -r $udev_rules $out/lib/udev/rules.d/

As you're creating a derivation already (by using `writeText`), maybe it's enough to link the rules, instead of copying them?
