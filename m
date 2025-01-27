From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerc: refactor and adopt
Date: Mon, 27 Jan 2025 15:18:15 +0000
Message-ID: <376879.rc1930701655@nixpkgs.nixlore.dev>
In-Reply-To: <376879.patch.9dbe664d61ec@nixpkgs.nixlore.dev>
References: <376879@nixpkgs.nixlore.dev> <376879.patch.9dbe664d61ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376879#discussion_r1930701655
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
> @@ -85,12 +82,22 @@ buildGoModule rec {
>      patchShebangs $out/libexec/aerc/filters
>    '';
>  
> -  meta = with lib; {
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

```suggestion
```
https://github.com/NixOS/nixpkgs/blob/e57ede447bea3601fe231895949804cf490bcd0c/pkgs/by-name/ve/versionCheckHook/hook.sh#L45
