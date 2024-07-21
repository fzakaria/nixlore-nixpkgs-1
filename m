From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.asyncua: 1.1.0 -> 1.1.5
Date: Sun, 21 Jul 2024 08:25:21 +0000
Message-ID: <328157.rc1685681484@nixpkgs.nixlore.dev>
In-Reply-To: <328157.rc1684925915@nixpkgs.nixlore.dev>
References: <328157@nixpkgs.nixlore.dev> <328157.rc1684925915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328157#discussion_r1685681484
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncua/default.nix b/pkgs/development/python-modules/asyncua/default.nix
> @@ -65,9 +61,10 @@ buildPythonPackage rec {
> [...]
>    pythonImportsCheck = [ "asyncua" ];
> 
> -  disabledTests = lib.optionals stdenv.isDarwin [
> +  disabledTests = [
>      # Failed: DID NOT RAISE <class 'asyncio.exceptions.TimeoutError'>
>      "test_publish"
> +  ] ++ lib.optionals stdenv.isDarwin [
>      # OSError: [Errno 48] error while attempting to bind on address ('127.0.0.1',...

Ah, `error while attempting to bind on address ('0.0.0.0'`, tests try to bind to 0.0.0.0, not to 127.0.0.1 as stated in comment, so __darwinAllowLocalNetworking doesn't help here.
