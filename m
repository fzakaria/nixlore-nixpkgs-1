From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsie: Add desktop entry and install icons
Date: Wed, 11 Dec 2024 12:51:26 +0000
Message-ID: <363929.rc1880144402@nixpkgs.nixlore.dev>
In-Reply-To: <363929.patch.a264d75d5c08@nixpkgs.nixlore.dev>
References: <363929@nixpkgs.nixlore.dev> <363929.patch.a264d75d5c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363929#discussion_r1880144402
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
> @@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  desktopItem = makeDesktopItem {
> +    name = finalAttrs.pname;
> +    desktopName = "Whatsie";
> +    icon = finalAttrs.pname;
> +    exec = finalAttrs.pname;
> +    comment = finalAttrs.meta.description;
> +  };

```suggestion
  desktopItems = [ (makeDesktopItem {
    name = finalAttrs.pname;
    desktopName = "Whatsie";
    icon = finalAttrs.pname;
    exec = finalAttrs.pname;
    comment = finalAttrs.meta.description;
  }) ];
  
  nativeBuildInputs = [ copyDesktopItems ];
```

(complete input and apply format)
