From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: disable broken tests
Date: Tue, 13 May 2025 21:57:50 +0000
Message-ID: <405978.rc2087692286@nixpkgs.nixlore.dev>
In-Reply-To: <405978.patch.dbd966868ddc@nixpkgs.nixlore.dev>
References: <405978@nixpkgs.nixlore.dev> <405978.patch.dbd966868ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405978#discussion_r2087692286
X-GitHub-Login: osbm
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

Can you use `tag` instead of `rev` ?
