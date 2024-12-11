From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bartender: add `passthru.updateScript`, format with `nixfmt-rfc-style`, use `lib.platforms.darwin`, 5.2.3 -> 5.2.7
Date: Wed, 11 Dec 2024 20:33:07 +0000
Message-ID: <363633.rc1880914998@nixpkgs.nixlore.dev>
In-Reply-To: <363633.rc1876846168@nixpkgs.nixlore.dev>
References: <363633@nixpkgs.nixlore.dev> <363633.rc1876846168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363633#discussion_r1880914998
X-GitHub-Login: getchoo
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

> Correct me if I'm wrong, but from my understanding, update scripts are supposed to be ran with https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix

They can be, but they can (or well, should be able to) also be run on their own. Sorta a nitpick, but I think it's a nice thing to account for
