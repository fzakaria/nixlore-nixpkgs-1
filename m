From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Thu, 27 Mar 2025 13:25:05 +0000
Message-ID: <393260.rc2016579077@nixpkgs.nixlore.dev>
In-Reply-To: <393260.rc2016510586@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev> <393260.rc2016510586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#discussion_r2016579077
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -36,18 +52,24 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      stripRoot = false;
>    };
>  
> -  npmDepsHash = "sha256-PLX/mN7xu8gMh2BkkyTncP3+rJ3nBmX+pHxl0ONXbe4=";
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +

I included the version from #393597, it should be up to date with the master now. I get the same error when running `nixpkgs-review pr 393260` just with `1.292.0` instead of `1.290.0`.
