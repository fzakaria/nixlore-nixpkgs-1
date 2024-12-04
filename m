From: "travgm" <travgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dclock: init at 0.1.0
Date: Wed, 04 Dec 2024 20:30:07 +0000
Message-ID: <361576.rc1870241419@nixpkgs.nixlore.dev>
In-Reply-To: <361576.rc1869995230@nixpkgs.nixlore.dev>
References: <361576@nixpkgs.nixlore.dev> <361576.rc1869995230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361576#discussion_r1870241419
X-GitHub-Login: travgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dclock/package.nix b/pkgs/by-name/dc/dclock/package.nix
> @@ -35,11 +35,11 @@ haskellPackages.mkDerivation {
> [...]
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Decimal clock that breaks your day into a 1000 decimal minutes";
>      homepage = "https://github.com/travgm/dclock";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ travgm ];
> +    maintainers = with maintainers; [ travgm ];

according to this for haskell packages how it is now is correct https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/haskell.section.md#chap-meta
