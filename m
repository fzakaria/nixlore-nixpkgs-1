From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-fish: revert part of #269493
Date: Sun, 17 Mar 2024 21:34:58 +0000
Message-ID: <296732.rc1527619138@nixpkgs.nixlore.dev>
In-Reply-To: <296732.rc1527618480@nixpkgs.nixlore.dev>
References: <296732@nixpkgs.nixlore.dev> <296732.rc1527618480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296732#discussion_r1527619138
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/oh-my-fish/default.nix b/pkgs/shells/fish/oh-my-fish/default.nix
> @@ -25,31 +25,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      chmod +x $out/bin/omf-install
> -    cat $out/bin/omf-install
> 
>      runHook postInstall
>    '';
> 
> -  meta = {
> +  meta = with lib; {

There's multiple initiative going on to remove `with lib;`, see it by yourself: https://github.com/NixOS/nixpkgs/pull/293767
