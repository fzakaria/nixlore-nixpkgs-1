From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Fri, 18 Jul 2025 11:07:36 +0000
Message-ID: <380249.rc2215773111@nixpkgs.nixlore.dev>
In-Reply-To: <380249.patch.35b5939fee8e@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev> <380249.patch.35b5939fee8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#discussion_r2215773111
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +    inherit (finalAttrs)
> +      pname
> +      pnpmInstallFlags
> +      version
> +      src
> +      ;
> +    hash = "sha256-WkSMA18QapbpYe2FMabD4yNmbg0WRdnymZHfv1VOjSk=";
> +  };

```suggestion
  pnpmDeps = pnpm.fetchDeps {
    inherit (finalAttrs)
      pname
      pnpmInstallFlags
      version
      src
      ;
    fetcherVersion = 2;
    hash = "sha256-WkSMA18QapbpYe2FMabD4yNmbg0WRdnymZHfv1VOjSk=";
  };
```
