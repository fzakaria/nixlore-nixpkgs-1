From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] bundler: 2.5.22 -> 2.6.2
Date: Fri, 14 Feb 2025 13:48:53 +0000
Message-ID: <377415.rc1956178939@nixpkgs.nixlore.dev>
In-Reply-To: <377415.patch.77e4ac8216d9@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev> <377415.patch.77e4ac8216d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415#discussion_r1956178939
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
> @@ -2,46 +2,38 @@
> [...]
> -      #!/usr/bin/env nix-shell
> -      #!nix-shell -i bash -p curl common-updater-scripts jq
> -
> -      set -eu -o pipefail
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];

```suggestion
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
```
Explicitly enable the install checks.
