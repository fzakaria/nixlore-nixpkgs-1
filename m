From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiddify-next: init at 1.1.1
Date: Wed, 10 Apr 2024 13:44:26 +0000
Message-ID: <303085.rc1559467215@nixpkgs.nixlore.dev>
In-Reply-To: <303085.r1991714600@nixpkgs.nixlore.dev>
References: <303085@nixpkgs.nixlore.dev> <303085.r1991714600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303085#discussion_r1559467215
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hiddify-next/default.nix b/pkgs/applications/networking/hiddify-next/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/applications
> +    cp ${hiddify}/bin/${name} $out/bin/${pname}
> +    cp -a ${appimageContents}/${pname}.desktop $out/share/applications/
> +    cp -a ${appimageContents}/usr/share/icons $out/share/
> +
> +    substituteInPlace $out/share/applications/${pname}.desktop \

```suggestion
    substituteInPlace $out/share/applications/hiddify.desktop \
```
