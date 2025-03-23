From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Sun, 23 Mar 2025 03:26:35 +0000
Message-ID: <369915.rc2009001248@nixpkgs.nixlore.dev>
In-Reply-To: <369915.patch.36a57b4eb836@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.patch.36a57b4eb836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2009001248
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +      their own mods, texture packs, saves, etc) and helps you manage them and
> +      their associated options with a simple interface.
> +    '';
> +    platforms = platforms.linux;
> +    license = licenses.gpl3Only;
> +    mainProgram = "polymc";
> +    maintainers = [ maintainers.orvitpng ];
> +  };

```suggestion
  meta = {
    homepage = "https://polymc.org/";
    downloadPage = "https://polymc.org/download/";
    changelog = "https://github.com/PolyMC/PolyMC/releases/tag/${finalAttrs.version}";
    description = "A free, open source launcher for Minecraft";
    longDescription = ''
      Allows you to have multiple, separate instances of Minecraft (each with
      their own mods, texture packs, saves, etc) and helps you manage them and
      their associated options with a simple interface.
    '';
    platforms = lib.platforms.linux;
    license = lib.licenses.gpl3Only;
    mainProgram = "polymc";
    maintainers = [ lib.maintainers.orvitpng ];
  };
```
