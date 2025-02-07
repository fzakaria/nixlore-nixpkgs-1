From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memogram: init at 0.2.2
Date: Fri, 07 Feb 2025 23:15:13 +0000
Message-ID: <379792.rc1947308940@nixpkgs.nixlore.dev>
In-Reply-To: <379792.patch.98cc4354ee8d@nixpkgs.nixlore.dev>
References: <379792@nixpkgs.nixlore.dev> <379792.patch.98cc4354ee8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379792#discussion_r1947308940
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memogram/package.nix b/pkgs/by-name/me/memogram/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-CUo5fPWNE4FP1Dtwb1rPNSPP/CAJvYGYYIMAx/oeSOc=";
> +  };
> +
> +  vendorHash = "sha256-BDGA7GpXS3/esBvb3+rC8ZgtER2OgBJ1bHZ6AHP/i4s=";
> +
> +  subPackages = [ "bin/memogram" ];
> +

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
  
  passthru = {
    updateScript = nix-update-script { };
  };

```
