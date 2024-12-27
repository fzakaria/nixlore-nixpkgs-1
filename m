From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 08:51:49 +0000
Message-ID: <368110.rc1898370464@nixpkgs.nixlore.dev>
In-Reply-To: <368110.patch.777b711efc19@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev> <368110.patch.777b711efc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898370464
X-GitHub-Login: kirillrdy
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

can't find any references why this is necessary
