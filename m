From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] materialize: fix on darwin + various improvements
Date: Thu, 05 Dec 2024 00:15:55 +0000
Message-ID: <361500.rc1870447528@nixpkgs.nixlore.dev>
In-Reply-To: <361500.rc1870086369@nixpkgs.nixlore.dev>
References: <361500@nixpkgs.nixlore.dev> <361500.rc1870086369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361500#discussion_r1870447528
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialize/package.nix b/pkgs/by-name/ma/materialize/package.nix
> @@ -168,6 +170,13 @@ rustPlatform.buildRustPackage rec {
>      install --mode=444 -D ./misc/dist/materialized.service $out/etc/systemd/system/materialized.service
>    '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/clusterd";

Thanks ! I updated the package and used `environmentd` in `versionCheckHook` too.
