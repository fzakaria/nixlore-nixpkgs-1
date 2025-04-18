From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix versionCheckHook in nativeInstallCheck
Date: Fri, 18 Apr 2025 09:45:55 +0000
Message-ID: <399584.rc2050427382@nixpkgs.nixlore.dev>
In-Reply-To: <399584.rc2050421908@nixpkgs.nixlore.dev>
References: <399584@nixpkgs.nixlore.dev> <399584.rc2050421908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399584#discussion_r2050427382
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
> @@ -37,11 +38,13 @@ buildGoModule (finalAttrs: {
> [...]
> -  doInstallCheck = true;
> -  nativeInstallCheck = [ versionCheckHook ];
> -  versionCheckProgramArg = "version";
> -
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {

Unfortunately no, because `versionCheckHook` unsets all environment variables.
