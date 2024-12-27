From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 08:54:33 +0000
Message-ID: <368110.rc1898371893@nixpkgs.nixlore.dev>
In-Reply-To: <368110.rc1898370464@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev> <368110.rc1898370464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898371893
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -24,24 +25,30 @@ buildPythonPackage rec {
> [...]
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
>      pyasn1
> +    standard-imghdr

python313 remove imghdr. It is and old standard library.
