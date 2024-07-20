From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.jam-mode: trivialBuild -> melpaBuild
Date: Sat, 20 Jul 2024 04:01:07 +0000
Message-ID: <328580.rc1685237585@nixpkgs.nixlore.dev>
In-Reply-To: <328580.patch.77b84751b6c8@nixpkgs.nixlore.dev>
References: <328580@nixpkgs.nixlore.dev> <328580.patch.77b84751b6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328580#discussion_r1685237585
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/default.nix
> @@ -20,10 +21,19 @@ trivialBuild rec {
>      runHook postUnpack
>    '';
>  
> -  meta = with lib; {
> +  patchPhase = ''

Any reason to not use `postPatch`?

----------

I do not remember precisely the link, but the rationale for not customizing the whole `patchPhase` is because a custom patch phase does not account for the `patches = [ . . . ];` attribute (especially when it comes from a custom overlay).
