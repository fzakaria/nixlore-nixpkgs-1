From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesnap: init at 0.8.2
Date: Wed, 11 Dec 2024 16:08:32 +0000
Message-ID: <364266.rc1880483743@nixpkgs.nixlore.dev>
In-Reply-To: <364266.patch.362f987f977a@nixpkgs.nixlore.dev>
References: <364266@nixpkgs.nixlore.dev> <364266.patch.362f987f977a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364266#discussion_r1880483743
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codesnap/package.nix b/pkgs/by-name/co/codesnap/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  cargoBuildFlags = [
> +    "-p"
> +    "codesnap-cli"
> +  ];
> +  cargoTestFlags = cargoBuildFlags;
> +
> +  meta = {

```suggestion
  cargoTestFlags = cargoBuildFlags;
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInsatllCheck = true;
  
  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
```
