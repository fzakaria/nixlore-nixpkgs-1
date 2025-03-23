From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: modernize
Date: Sun, 23 Mar 2025 14:23:45 +0000
Message-ID: <389827.rc2009130943@nixpkgs.nixlore.dev>
In-Reply-To: <389827.patch.fb2a9622a16c@nixpkgs.nixlore.dev>
References: <389827@nixpkgs.nixlore.dev> <389827.patch.fb2a9622a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389827#discussion_r2009130943
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piston-cli/package.nix b/pkgs/by-name/pi/piston-cli/package.nix
> @@ -48,16 +46,17 @@ python3Packages.buildPythonApplication rec {
>    ];
>  
>    nativeCheckInputs = [ versionCheckHook ];
> -  versionCheckProgramArg = [ "--version" ];
>    versionCheckProgram = "${placeholder "out"}/bin/piston";
> +  doInstallCheck = true;

For python packages, the `checkPhase` is mapped to the `installCheckPhase`, and is enabled by default.
This is why `versionCheckHook` is in `nativeCheckInputs` and not `nativeInstallCheckInputs`.
