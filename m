From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleeting-plugin-aws: init at 1.0.0
Date: Mon, 23 Dec 2024 03:36:59 +0000
Message-ID: <338276.rc1895203924@nixpkgs.nixlore.dev>
In-Reply-To: <338276.patch.d5edf6df6120@nixpkgs.nixlore.dev>
References: <338276@nixpkgs.nixlore.dev> <338276.patch.d5edf6df6120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338276#discussion_r1895203924
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleeting-plugin-aws/package.nix b/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      "-X ${ldflagsPackageVariablePrefix}.REVISION=${src.rev}"
> +    ];
> +
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  versionCheckProgram = "${builtins.placeholder "out"}/bin/${meta.mainProgram}";

Changing meta shouldn't ever cause rebuilds
```suggestion
  versionCheckProgram = "${builtins.placeholder "out"}/bin/fleeting-plugin-aws";
```
