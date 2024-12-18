From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.34.0 -> 0.35.3
Date: Wed, 18 Dec 2024 13:27:04 +0000
Message-ID: <356864.rc1890238698@nixpkgs.nixlore.dev>
In-Reply-To: <356864.rc1890218160@nixpkgs.nixlore.dev>
References: <356864@nixpkgs.nixlore.dev> <356864.rc1890218160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356864#discussion_r1890238698
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbound/package-common.nix b/pkgs/by-name/up/upbound/package-common.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  versionCheckProgramArg = "version";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  doCheck = !(with stdenvNoCC; isDarwin && isAarch64); # turning off tests in this case as ofBorg does not ternimate waiting for a builder

IMO this should just stay unset. There is no checkPhase for this package.
