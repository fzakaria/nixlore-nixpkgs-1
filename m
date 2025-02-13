From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mount-zip: 1.0.15 -> 1.6
Date: Thu, 13 Feb 2025 17:17:28 +0000
Message-ID: <373348.rc1954915196@nixpkgs.nixlore.dev>
In-Reply-To: <373348.patch.3aafac930376@nixpkgs.nixlore.dev>
References: <373348@nixpkgs.nixlore.dev> <373348.patch.3aafac930376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373348#discussion_r1954915196
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mount-zip/package.nix b/pkgs/by-name/mo/mount-zip/package.nix
> @@ -35,19 +35,23 @@ stdenv.mkDerivation (finalAttrs: {
>      libzip
>    ];
>  
> -  makeFlags = [ "prefix=$(out)" ];
> +  makeFlags = [ "PREFIX=$(out)" ];

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

  passthru = {
    updateScript = gitUpdater { rev-prefix = "v"; };
  };

```
