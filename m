From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: add darwin support
Date: Sun, 03 Mar 2024 09:55:24 +0000
Message-ID: <292984.rc1510227557@nixpkgs.nixlore.dev>
In-Reply-To: <292984.patch.fcbd023d3cf5@nixpkgs.nixlore.dev>
References: <292984@nixpkgs.nixlore.dev> <292984.patch.fcbd023d3cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292984#discussion_r1510227557
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -17,139 +17,172 @@
> [...]
> +      runHook preInstall
> +      mkdir -p "$out/Applications/Element.app"
> +      cp -R . "$out/Applications/Element.app"
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; metaCommon // {
> +      maintainers = with maintainers; [ eliandoran ];

```suggestion
      maintainers = with maintainers; [ eliandoran ];
      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
