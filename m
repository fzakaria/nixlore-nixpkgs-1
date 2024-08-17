From: "Panakotta00" <Panakotta00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: 3.07.1 -> 3.15.2
Date: Sat, 17 Aug 2024 14:49:40 +0000
Message-ID: <334459.rc1720787593@nixpkgs.nixlore.dev>
In-Reply-To: <334459.rc1720342675@nixpkgs.nixlore.dev>
References: <334459@nixpkgs.nixlore.dev> <334459.rc1720342675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334459#discussion_r1720787593
X-GitHub-Login: Panakotta00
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

tbh, I rather do not want it to be its own derivation at all. I'm new to NixOS so not sure how it is done properly otherwise. I've seen that this is supposed to be ideomatic, so here we are.
