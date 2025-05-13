From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: disable broken tests
Date: Tue, 13 May 2025 22:00:06 +0000
Message-ID: <405978.rc2087694353@nixpkgs.nixlore.dev>
In-Reply-To: <405978.rc2087692286@nixpkgs.nixlore.dev>
References: <405978@nixpkgs.nixlore.dev> <405978.rc2087692286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405978#discussion_r2087694353
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -25,9 +26,11 @@ buildPythonPackage rec {
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-AguMhI/MO4DNexe5azVEXOw7laTRBN0ecFW81qqh0rY=";
> +  src = fetchFromGitHub {
> +    owner = "skorch-dev";
> +    repo = "skorch";
> +    rev = "v${version}";

Done. How on earth did I miss that?
