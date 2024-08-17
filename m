From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: 3.07.1 -> 3.15.2
Date: Sat, 17 Aug 2024 20:56:29 +0000
Message-ID: <334459.rc1720833192@nixpkgs.nixlore.dev>
In-Reply-To: <334459.rc1720342675@nixpkgs.nixlore.dev>
References: <334459@nixpkgs.nixlore.dev> <334459.rc1720342675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334459#discussion_r1720833192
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

Just set `udevRules = ''[content]''` on the derivation (or `inherit` it, if you move it in the `let ... in`). Also set `passAsFile = ["udevRules"];` on the derivation, and anywhere in the scripts you have access to `$udevRulesPath`, which you can now `cp` without creating any extra derivations.
