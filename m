From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentofu-ls: 0-unstable-2025-02-26 -> 0.0.2
Date: Tue, 10 Jun 2025 15:23:06 +0000
Message-ID: <415582.rc2138198028@nixpkgs.nixlore.dev>
In-Reply-To: <415582.patch.ca2feddd846a@nixpkgs.nixlore.dev>
References: <415582@nixpkgs.nixlore.dev> <415582.patch.ca2feddd846a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415582#discussion_r2138198028
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu-ls/package.nix b/pkgs/by-name/op/opentofu-ls/package.nix
> @@ -41,15 +42,20 @@ buildGoModule {
>  
>    __darwinAllowLocalNetworking = true;
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/tofu-ls";

If we move the file we can get rid of this line.
