From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bartender: add `passthru.updateScript`, format with `nixfmt-rfc-style`, use `lib.platforms.darwin`, 5.2.3 -> 5.2.7
Date: Tue, 10 Dec 2024 00:12:20 +0000
Message-ID: <363633.rc1876957904@nixpkgs.nixlore.dev>
In-Reply-To: <363633.rc1876846168@nixpkgs.nixlore.dev>
References: <363633@nixpkgs.nixlore.dev> <363633.rc1876846168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363633#discussion_r1876957904
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bartender/package.nix b/pkgs/by-name/ba/bartender/package.nix
> @@ -32,17 +39,37 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = lib.getExe (writeShellApplication {
> +    name = "bartender-update-script";
> +    runtimeInputs = [
> +      curl

Correct me if I'm wrong, but from my understanding, update scripts are supposed to be ran with https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix *(e.g. `APP=bartender; nix-shell --pure ./maintainers/scripts/update.nix --argstr package "$APP" --argstr commit true --argstr skip-prompt true`)*

And in `update.nix` we have this line: https://github.com/NixOS/nixpkgs/blob/0311f6c40e0a7ea6bb1e967b5a607871c654d5f6/maintainers/scripts/update.nix#L234

Which gives us the `cacert` already, or am I missing something?
