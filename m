From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lockbook: init at 0.9.15
Date: Fri, 29 Nov 2024 09:03:26 +0000
Message-ID: <358794.rc1863186365@nixpkgs.nixlore.dev>
In-Reply-To: <358794.patch.9b0e7e5e504f@nixpkgs.nixlore.dev>
References: <358794@nixpkgs.nixlore.dev> <358794.patch.9b0e7e5e504f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358794#discussion_r1863186365
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  doCheck = false;
> +  cargoBuildFlags = [
> +    "--package"
> +    "lockbook-cli"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
