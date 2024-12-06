From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: 3.07.1 -> 3.15.2
Date: Fri, 06 Dec 2024 10:35:15 +0000
Message-ID: <334459.rc1873013750@nixpkgs.nixlore.dev>
In-Reply-To: <334459.rc1720342675@nixpkgs.nixlore.dev>
References: <334459@nixpkgs.nixlore.dev> <334459.rc1720342675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334459#discussion_r1873013750
X-GitHub-Login: SuperSandro2000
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

```suggestion
    ln -s $udev_rules $out/lib/udev/rules.d/66-sdrplay.rules
```
