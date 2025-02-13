From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mount-zip: 1.0.15 -> 1.6
Date: Thu, 13 Feb 2025 17:40:53 +0000
Message-ID: <373348.rc1954948134@nixpkgs.nixlore.dev>
In-Reply-To: <373348.patch.3aafac930376@nixpkgs.nixlore.dev>
References: <373348@nixpkgs.nixlore.dev> <373348.patch.3aafac930376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373348#discussion_r1954948134
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mount-zip/package.nix b/pkgs/by-name/mo/mount-zip/package.nix
> @@ -35,19 +37,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  meta = with lib; {
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +  passthru = {

```suggestion
  doInstallCheck = true;

  passthru = {
```
nit
