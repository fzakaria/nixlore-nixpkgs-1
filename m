From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chance: init at 4.0.0
Date: Sat, 06 Jul 2024 23:40:03 +0000
Message-ID: <324090.rc1667494323@nixpkgs.nixlore.dev>
In-Reply-To: <324090.patch.699e2e9d1aa0@nixpkgs.nixlore.dev>
References: <324090@nixpkgs.nixlore.dev> <324090.patch.699e2e9d1aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324090#discussion_r1667494323
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chance/package.nix b/pkgs/by-name/ch/chance/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    repo = "rollit";
> +    rev = finalAttrs.version;
> +    hash = "sha256-2lZ7iMHMFE1wTSlJj0mIUV62jO0NundYiOC8rdUJGkQ=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    name = "chance-${finalAttrs.version}";

```suggestion
    inherit (finalAttrs) pname version src;
```
