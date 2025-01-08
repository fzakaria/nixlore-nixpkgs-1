From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-linstor: init at 0.3.1
Date: Wed, 08 Jan 2025 14:38:22 +0000
Message-ID: <370315.rc1907286133@nixpkgs.nixlore.dev>
In-Reply-To: <370315.patch.1465cc75e5cc@nixpkgs.nixlore.dev>
References: <370315@nixpkgs.nixlore.dev> <370315.patch.1465cc75e5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370315#discussion_r1907286133
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-linstor/package.nix b/pkgs/by-name/ku/kubectl-linstor/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "kubectl-linstor";
> +    tag = "v${version}";
> +    hash = "sha256-1wXhrnQlOIg2mJi6DhHGcb+OxSblDq+V95pZ5bl72R4=";
> +  };
> +
> +  vendorHash = "sha256-3PnXB8AfZtgmYEPJuh0fwvG38dtngoS/lxyx3H+rvFs=";
> +
> +  meta = {

```suggestion
  vendorHash = "sha256-3PnXB8AfZtgmYEPJuh0fwvG38dtngoS/lxyx3H+rvFs=";
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
  
  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
```
Can you please try those ?
