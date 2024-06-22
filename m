From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panvimdoc: init at 4.0.1
Date: Sat, 22 Jun 2024 22:26:05 +0000
Message-ID: <321839.rc1649805547@nixpkgs.nixlore.dev>
In-Reply-To: <321839.patch.2725312e0301@nixpkgs.nixlore.dev>
References: <321839@nixpkgs.nixlore.dev> <321839.patch.2725312e0301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321839#discussion_r1649805547
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panvimdoc/package.nix b/pkgs/by-name/pa/panvimdoc/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +        pandoc
> +        vim
> +        neovim-unwrapped
> +      ]
> +    }
> +  '';
> +
> +  meta = {

```suggestion
  '';
  
  passthru = {
    tests.version = testers.testVersion { package = panvimdoc; };
    updateScript = nix-update-script { };
  };

  meta = {
```
