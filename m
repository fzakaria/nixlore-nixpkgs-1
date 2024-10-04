From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.4.11 -> 0.4.18
Date: Fri, 04 Oct 2024 08:10:22 +0000
Message-ID: <346367.rc1787335112@nixpkgs.nixlore.dev>
In-Reply-To: <346367.rc1787332726@nixpkgs.nixlore.dev>
References: <346367@nixpkgs.nixlore.dev> <346367.rc1787332726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346367#discussion_r1787335112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -65,8 +64,13 @@ python3Packages.buildPythonApplication rec {
>  
>    pythonImportsCheck = [ "uv" ];
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];

I don't know how new it is, but I discovered it this week.
It's pretty nice as it performs the check at build time so it is less likely to be forgotten.
