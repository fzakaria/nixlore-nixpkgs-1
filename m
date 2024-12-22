From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: add versionCheckHook and updateScript
Date: Sun, 22 Dec 2024 18:59:15 +0000
Message-ID: <367396.rc1895026150@nixpkgs.nixlore.dev>
In-Reply-To: <367396.patch.29350f383e1e@nixpkgs.nixlore.dev>
References: <367396@nixpkgs.nixlore.dev> <367396.patch.29350f383e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367396#discussion_r1895026150
X-GitHub-Login: PerchunPak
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

How did r-ryanth create #367262 if it wasn't set?
