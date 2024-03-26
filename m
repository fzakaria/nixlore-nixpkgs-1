From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: init at 4.4.1
Date: Tue, 26 Mar 2024 19:55:36 +0000
Message-ID: <298938.rc1540015807@nixpkgs.nixlore.dev>
In-Reply-To: <298938.patch.afaaa840c1d1@nixpkgs.nixlore.dev>
References: <298938@nixpkgs.nixlore.dev> <298938.patch.afaaa840c1d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298938#discussion_r1540015807
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    mv $out/share/php/${finalAttrs.pname}/{migrations,public,src,config,bin,templates,tests,translations,vendor,symfony.lock,composer.json,composer.lock} $out
> +    # Save the upstream .env file for reference, but rename it so it is not loaded
> +    mv $out/share/php/${finalAttrs.pname}/.env $out/env-upstream
> +    rm -rf "$out/share"
> +  '';
> +
> +  composerLock = ./composer.lock;
> +  vendorHash = "sha256-WGeNwBRzfUXa7kPIwd7/5dPXDjaBxXirAJcm6lNzueY=";

```suggestion
  vendorHash = "sha256-WGeNwBRzfUXa7kPIwd7/5dPXDjaBxXirAJcm6lNzueY=";
```
Please move the hash to just after `src`. Notice the hash may change when updating the package. So it is good to have at the top. Also move `composerLock` to top (it would be fetch phase, right?).
