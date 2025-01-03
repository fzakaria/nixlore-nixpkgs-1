From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ast-grep: rename command sg to ast-grep
Date: Fri, 03 Jan 2025 19:47:34 +0000
Message-ID: <369666.rc1902111537@nixpkgs.nixlore.dev>
In-Reply-To: <369666.rc1902109196@nixpkgs.nixlore.dev>
References: <369666@nixpkgs.nixlore.dev> <369666.rc1902109196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369666#discussion_r1902111537
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
> @@ -26,11 +27,16 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
> +  cargoBuildFlags = [
> +    "--package ast-grep"
> +    "--bin ast-grep"
> +  ];
> +
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

This would need to use `emulatorAvailable`.
