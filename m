From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Wed, 07 May 2025 07:08:06 +0000
Message-ID: <395892.rc2076952137@nixpkgs.nixlore.dev>
In-Reply-To: <395892.patch.3ac12307ee22@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev> <395892.patch.3ac12307ee22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#discussion_r2076952137
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D luau-lsp $out/bin/luau-lsp
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
