From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.caldav: override xandikos to use the same python version
Date: Sat, 16 Dec 2023 21:46:49 +0000
Message-ID: <274788.rc1428939279@nixpkgs.nixlore.dev>
In-Reply-To: <274788.rc1428936279@nixpkgs.nixlore.dev>
References: <274788@nixpkgs.nixlore.dev> <274788.rc1428936279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274788#discussion_r1428939279
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
> @@ -44,7 +45,7 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> -    xandikos
> +    (xandikos.override { python3Packages = python.pkgs; })

Yeah that's true, but it might change in the future.
