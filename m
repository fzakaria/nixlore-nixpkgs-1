From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basilk: init at 0.2.0
Date: Fri, 27 Dec 2024 18:58:15 +0000
Message-ID: <350812.rc1898672409@nixpkgs.nixlore.dev>
In-Reply-To: <350812.patch.aa1cc643da0c@nixpkgs.nixlore.dev>
References: <350812@nixpkgs.nixlore.dev> <350812.patch.aa1cc643da0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350812#discussion_r1898672409
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basilk/package.nix b/pkgs/by-name/ba/basilk/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "gabalpha";
> +    repo = "basilk";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-b77vVf+WbDNzKwGaMJvgMEMCC41h5TXmg45OM9g4v+4=";
> +  };
> +
> +  cargoHash = "sha256-ZYyRUqWbwAoNaGuCXJvqWTgUm5jNpihqvPe5SsfjEq4=";
> +

```suggestion
  cargoHash = "sha256-ZYyRUqWbwAoNaGuCXJvqWTgUm5jNpihqvPe5SsfjEq4=";

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

  passthru = {
    updateScript = nix-update-script { };
  };

```
