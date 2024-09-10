From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.humann: init at 3.0.0
Date: Tue, 10 Sep 2024 12:43:33 +0000
Message-ID: <340539.rc1751878523@nixpkgs.nixlore.dev>
In-Reply-To: <340539.patch.5a831c2e763a@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev> <340539.patch.5a831c2e763a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539#discussion_r1751878523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5812,6 +5812,12 @@ self: super: with self; {
>  
>    humanize = callPackage ../development/python-modules/humanize { };
>  
> +  humann = callPackage ../development/python-modules/humann { };
> +
> +  humann-unwrapped = callPackage ../development/python-modules/humann {
> +    humann-db = null;
> +  };

```suggestion
  humann = callPackage ../development/python-modules/humann { };

```

we don't do wrapped packages in pythonPackages. If the wrapper is important to have or not have, it should be moved to top-level.nix. Since the output size is to big for hydra, we probably need to default to the unwrapped
