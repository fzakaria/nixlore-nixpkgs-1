From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ftb-app: init at 1.27.2
Date: Sat, 15 Feb 2025 21:31:37 +0000
Message-ID: <382405.rc1957194756@nixpkgs.nixlore.dev>
In-Reply-To: <382405.patch.ee4f1a853f12@nixpkgs.nixlore.dev>
References: <382405@nixpkgs.nixlore.dev> <382405.patch.ee4f1a853f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382405#discussion_r1957194756
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ft/ftb-app/package.nix b/pkgs/by-name/ft/ftb-app/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      categories = ["Game"];
> +    };
> +
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/applications
> +      cp ${desktopItem}/share/applications/* $out/share/applications/
> +    '';
> +

You can also add a update script for making it easier to update the package

```suggestion

    passthru.updateScript = nix-update-script { };
    
```
