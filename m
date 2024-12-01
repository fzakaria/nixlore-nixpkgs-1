From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cedar: init at 4.2.2
Date: Sun, 01 Dec 2024 03:05:12 +0000
Message-ID: <360328.rc1864714985@nixpkgs.nixlore.dev>
In-Reply-To: <360328.patch.4907ac1bfd69@nixpkgs.nixlore.dev>
References: <360328@nixpkgs.nixlore.dev> <360328.patch.4907ac1bfd69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360328#discussion_r1864714985
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cedar/package.nix b/pkgs/by-name/ce/cedar/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "cedar-policy";
> +    repo = "cedar";
> +    rev = "v${version}";
> +    hash = "sha256-p8idQx3HGO/ikL0pDTPXx5+rD2sRpXANqs/g51BL554=";
> +  };
> +
> +  cargoHash = "sha256-GuXifjQkH8jV9mT3UYU6rUZB1qO5Xl9tvYJW7MjcW0U=";
> +

```suggestion

  passthru = {
    tests.version = testers.testVersion { package = cedar; };
    updateScript = nix-update-script { };
  };

```

Not required, but I'd recommend adding a basic test and update script to make this a bit more maintainable
