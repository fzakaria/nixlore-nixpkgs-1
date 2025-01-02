From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 3.0.0 -> 3.1.0, fix build, tweaking
Date: Thu, 02 Jan 2025 18:44:49 +0000
Message-ID: <370313.rc1901163926@nixpkgs.nixlore.dev>
In-Reply-To: <370313.patch.1ac626c6821b@nixpkgs.nixlore.dev>
References: <370313@nixpkgs.nixlore.dev> <370313.patch.1ac626c6821b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370313#discussion_r1901163926
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
> @@ -120,17 +61,22 @@ python3Packages.buildPythonApplication rec {
> [...]
>        ]
>      }"
>    ];
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
> +

It's quite annoying, but with python packages, this should go in `nativeCheckInputs`.
