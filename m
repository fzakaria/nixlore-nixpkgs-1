From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picotool: add udev rules
Date: Sun, 05 Nov 2023 05:48:28 +0000
Message-ID: <265576.rc1382511786@nixpkgs.nixlore.dev>
In-Reply-To: <265576.patch.54ea3c518b55@nixpkgs.nixlore.dev>
References: <265576@nixpkgs.nixlore.dev> <265576.patch.54ea3c518b55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265576#discussion_r1382511786
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/picotool/default.nix b/pkgs/development/tools/picotool/default.nix
> @@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ cmake pkg-config ];
>    cmakeFlags = [ "-DPICO_SDK_PATH=${pico-sdk}/lib/pico-sdk" ];
>  
> +  postInstall = ''
> +    mkdir -p $out/etc/udev/rules.d
> +    cp ../udev/99-picotool.rules $out/etc/udev/rules.d

```suggestion
    install -Dm444 ../udev/99-picotool.rules -t $out/etc/udev/rules.d
```

and the `mkdir` line can be removed
