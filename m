From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: add postInstallCheck
Date: Thu, 23 May 2024 13:12:52 +0000
Message-ID: <313979.rc1611670591@nixpkgs.nixlore.dev>
In-Reply-To: <313979.patch.4ce8fa57dfd7@nixpkgs.nixlore.dev>
References: <313979@nixpkgs.nixlore.dev> <313979.patch.4ce8fa57dfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313979#discussion_r1611670591
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/package.nix b/pkgs/by-name/pl/platformsh/package.nix
> @@ -50,6 +50,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  doInstallCheck = true;
> +
> +  postInstallCheck = ''
> +    stat "''${!outputBin}/bin/${finalAttrs.meta.mainProgram}"

The tester in passthru should be enough as it does kinda --version on that expected binary
