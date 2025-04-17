From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: move to by-name, cleanup
Date: Thu, 17 Apr 2025 11:55:11 +0000
Message-ID: <399424.rc2048793400@nixpkgs.nixlore.dev>
In-Reply-To: <399424.patch.271061c86353@nixpkgs.nixlore.dev>
References: <399424@nixpkgs.nixlore.dev> <399424.patch.271061c86353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399424#discussion_r2048793400
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
> @@ -74,6 +74,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };

Neat! Thanks for this!
