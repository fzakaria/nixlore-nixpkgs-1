From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Wed, 21 May 2025 18:49:58 +0000
Message-ID: <377334.rc2100953323@nixpkgs.nixlore.dev>
In-Reply-To: <377334.rc2100942711@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev> <377334.rc2100942711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#discussion_r2100953323
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -87,6 +96,12 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "-v";

Yes, but this ensures that the version is checked.
Even if it's set by default.
For me, this allows for better control;
