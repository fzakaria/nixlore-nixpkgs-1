From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: add versionCheckHook and updateScript
Date: Sun, 22 Dec 2024 19:31:02 +0000
Message-ID: <367396.rc1895033502@nixpkgs.nixlore.dev>
In-Reply-To: <367396.rc1895026150@nixpkgs.nixlore.dev>
References: <367396@nixpkgs.nixlore.dev> <367396.rc1895026150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367396#discussion_r1895033502
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -246,6 +248,16 @@ stdenv.mkDerivation (
> [...]
> +    nativeInstallCheckInputs = [
> +      versionCheckHook
> +    ];
> +    versionCheckProgramArg = [ "--version" ];
> +    doInstallCheck = true;
> +
> +    passthru = {
> +      updateScript = nix-update-script { };

Good question.
