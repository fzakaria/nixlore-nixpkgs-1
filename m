From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Fri, 21 Mar 2025 18:36:06 +0000
Message-ID: <391262.rc2008134230@nixpkgs.nixlore.dev>
In-Reply-To: <391262.rc2003743469@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.rc2003743469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2008134230
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
> @@ -22,7 +22,8 @@ buildPythonPackage rec {
>    src = fetchFromGitHub {
>      owner = "lmfit";
>      repo = "uncertainties";
> -    tag = version;
> +    # tag = version; # will fail
> +    rev = "1238d37c6ed87d018e696589716de488e7d9eca7";

I just checked both tag and revision and both worked. I would drop this commit since it doesn't really make sense.

That README comment isnt about tags vs commits anyway.
