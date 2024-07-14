From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edl: add udev rules
Date: Sun, 14 Jul 2024 03:34:50 +0000
Message-ID: <323878.rc1677007136@nixpkgs.nixlore.dev>
In-Reply-To: <323878.patch.39b4fb714e80@nixpkgs.nixlore.dev>
References: <323878@nixpkgs.nixlore.dev> <323878.patch.39b4fb714e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323878#discussion_r1677007136
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/edl/default.nix b/pkgs/development/embedded/edl/default.nix
> @@ -28,11 +20,27 @@ python3Packages.buildPythonPackage rec {
> [...]
> +  postPatch = ''
> +    sed -i '/'usb'/d' setup.py
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/etc/udev/rules.d
> +    cp $src/Drivers/50-android.rules $out/etc/udev/rules.d/50-android.rules
> +    cp $src/Drivers/51-edl.rules $out/etc/udev/rules.d/51-edl.rules

```suggestion
    mkdir -p $out/etc/udev/rules.d
    cp $src/Drivers/51-edl.rules $out/etc/udev/rules.d/51-edl.rules
```
