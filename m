From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm-fido: init at 0-unstable-2024-10-30
Date: Tue, 05 Nov 2024 07:41:34 +0000
Message-ID: <352282.rc1828867495@nixpkgs.nixlore.dev>
In-Reply-To: <352282.patch.5e526681a7df@nixpkgs.nixlore.dev>
References: <352282@nixpkgs.nixlore.dev> <352282.patch.5e526681a7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352282#discussion_r1828867495
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm-fido/package.nix b/pkgs/by-name/tp/tpm-fido/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  ldFlags = [
> +    "-s "
> +    "-w"
> +  ];
> +
> +  meta = {

```suggestion
  ];

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

  meta = {
```
Can you maybe try to add this please?
