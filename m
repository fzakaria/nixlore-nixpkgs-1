From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passepartui: init at 0.1.3
Date: Wed, 20 Nov 2024 11:08:05 +0000
Message-ID: <357156.rc1850119113@nixpkgs.nixlore.dev>
In-Reply-To: <357156.patch.6ead5e70c054@nixpkgs.nixlore.dev>
References: <357156@nixpkgs.nixlore.dev> <357156.patch.6ead5e70c054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357156#discussion_r1850119113
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passepartui/package.nix b/pkgs/by-name/pa/passepartui/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      hash = "sha256-BWI9KkHELgJmWcdSaS51yj+W+11PdBpncwyf9SwYhHw=";
> +    })
> +  ];
> +
> +  cargoHash = "sha256-6CTbJ0o9/HzCp9DK1YnPO3mZ1CINgja/plwDRShn+Ls=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };

```suggestion
    updateScript = nix-update-script {
      extraArgs = [
        "--version-regex"
        "'v(\d+\.\d+\.\d+)'"
      ];
    };
```

It might be worth adding a version regex here? Not sure, i am a a bit inexperienced with update scripts, but might be worth considering.
