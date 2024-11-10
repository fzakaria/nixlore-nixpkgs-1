From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttysvr: init at 0.3.3
Date: Sun, 10 Nov 2024 22:24:14 +0000
Message-ID: <347166.rc1835798696@nixpkgs.nixlore.dev>
In-Reply-To: <347166.patch.fdd3f0bd8d3c@nixpkgs.nixlore.dev>
References: <347166@nixpkgs.nixlore.dev> <347166.patch.fdd3f0bd8d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347166#discussion_r1835798696
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttysvr/package.nix b/pkgs/by-name/tt/ttysvr/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +        lib.makeLibraryPath [
> +          libGL
> +          vulkan-loader
> +        ]
> +      }
> +  '';
> +
> +  meta = {

```suggestion
  '';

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
