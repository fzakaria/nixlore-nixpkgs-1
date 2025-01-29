From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Wed, 29 Jan 2025 13:19:25 +0000
Message-ID: <377405.rc1933866784@nixpkgs.nixlore.dev>
In-Reply-To: <377405.r2581007638@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.r2581007638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r1933866784
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lintrunner/default.nix b/pkgs/development/python-modules/lintrunner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    hash = "sha256-dv/CznOB/VFx1PM+cYmdHuiK7d8z/HUQbDt5iy5LUTI=";
> +  };
> +
> +  # Adding maturninBuildHook will automatically build and install the executable
> +  nativeBuildInputs = [
> +    maturin
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook

```suggestion
  build-system = [ rustPlatform.maturinBuildHook ];

  nativeBuildInputs = [
    rustPlatform.cargoSetupHook
```
