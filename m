From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Mon, 02 Jun 2025 12:02:12 +0000
Message-ID: <408421.rc2120942492@nixpkgs.nixlore.dev>
In-Reply-To: <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2120942492
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dsnet.nix b/nixos/modules/services/networking/dsnet.nix
> @@ -0,0 +1,184 @@
> [...]
> +        ${lib.getExe cfg.package} patch < ${patchFile}
> +        ${lib.getExe cfg.package} sync < ${patchFile}
> +      '';
> +
> +      # reload _instead_ of restarting on change
> +      reloadIfChanged = true;
> +    };
> +  };

```suggestion
  };

  meta.maintainers = [ lib.maintainers.naggie ];
```
