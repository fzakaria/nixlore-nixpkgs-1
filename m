From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chance: init at 4.0.0
Date: Fri, 05 Jul 2024 04:10:12 +0000
Message-ID: <324090.rc1666242895@nixpkgs.nixlore.dev>
In-Reply-To: <324090.patch.699e2e9d1aa0@nixpkgs.nixlore.dev>
References: <324090@nixpkgs.nixlore.dev> <324090.patch.699e2e9d1aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324090#discussion_r1666242895
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chance/package.nix b/pkgs/by-name/ch/chance/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    repo = "rollit";
> +    rev = finalAttrs.version;
> +    hash = "sha256-2lZ7iMHMFE1wTSlJj0mIUV62jO0NundYiOC8rdUJGkQ=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    name = "${finalAttrs.pname}-${finalAttrs.version}";

```suggestion
    name = "chance-${finalAttrs.version}";
```
