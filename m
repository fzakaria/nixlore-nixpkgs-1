From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.vxi11: drop nose dependency
Date: Fri, 26 Jul 2024 23:07:45 +0000
Message-ID: <329994.rc1693681059@nixpkgs.nixlore.dev>
In-Reply-To: <329994.rc1693322915@nixpkgs.nixlore.dev>
References: <329994@nixpkgs.nixlore.dev> <329994.rc1693322915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329994#discussion_r1693681059
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vxi11/default.nix b/pkgs/development/python-modules/vxi11/default.nix
> @@ -17,10 +18,14 @@ buildPythonPackage rec {
> [...]
>  
> -  nativeCheckInputs = [ nose ];
> -  checkPhase = ''
> -    nosetests
> -  '';
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/python-ivi/python-vxi11/pull/47.patch";

Oh, sorry, I forgot to mention: you should use the upstream repo owner in the URLs too, as it’s stabler (forks can get deleted).
