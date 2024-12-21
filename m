From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.20.2 -> 0.21.0
Date: Sat, 21 Dec 2024 13:34:36 +0000
Message-ID: <366515.rc1894630056@nixpkgs.nixlore.dev>
In-Reply-To: <366515.patch.b583f03b4d08@nixpkgs.nixlore.dev>
References: <366515@nixpkgs.nixlore.dev> <366515.patch.b583f03b4d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366515#discussion_r1894630056
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -97,21 +106,28 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };

Hi. Why is it necessary to set `updateScript` manually? 👀
