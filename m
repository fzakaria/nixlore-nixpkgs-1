From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-i18next-gen: init at 1.1.0
Date: Tue, 09 Jan 2024 21:23:39 +0000
Message-ID: <267454.rc1446628197@nixpkgs.nixlore.dev>
In-Reply-To: <267454.patch.d6ba455abefc@nixpkgs.nixlore.dev>
References: <267454@nixpkgs.nixlore.dev> <267454.patch.d6ba455abefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267454#discussion_r1446628197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix b/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-RBBTJA3sEpI5nIqhifDZGldUnVvaGK2ZeYqgvccODQ0=";
> +  };
> +
> +  npmDepsHash = "sha256-eXh73Wb5x/7DLJk5bcpn3EkCAj8of76DrRoCHNHdvxE=";
> +
> +  dontNpmBuild = true;
> +  npmInstallFlags = "--omit=dev";

Please add a comment with the reason, e.g.
```suggestion

  # we can't download Elm during npm install
  npmInstallFlags = "--omit=dev";
```
