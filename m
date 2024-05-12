From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xairedit: init at 1.8.1
Date: Sun, 12 May 2024 05:01:55 +0000
Message-ID: <310943.rc1597551955@nixpkgs.nixlore.dev>
In-Reply-To: <310943.patch.3e72f824c3c1@nixpkgs.nixlore.dev>
References: <310943@nixpkgs.nixlore.dev> <310943.patch.3e72f824c3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310943#discussion_r1597551955
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midas/generic.nix b/pkgs/applications/audio/midas/generic.nix
> @@ -12,25 +12,48 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "${pname}";

I'm not sure how I feel about this. Firstly, the quotes and the braces are completely unnecessary as you can just use pname directly, but I don't think using pname is a good idea at all — theoretically someone can just override pname and ruin everything. 

Given this is a 'generic' version of a bunch of different packages, maybe you could accept differently-named parameters that are hard to accidentally override?
