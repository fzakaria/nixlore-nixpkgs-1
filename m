From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.caldav: override xandikos to use the same python version
Date: Sat, 16 Dec 2023 21:43:40 +0000
Message-ID: <274788.rc1428938085@nixpkgs.nixlore.dev>
In-Reply-To: <274788.rc1428936279@nixpkgs.nixlore.dev>
References: <274788@nixpkgs.nixlore.dev> <274788.rc1428936279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274788#discussion_r1428938085
X-GitHub-Login: NickCao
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

https://github.com/NixOS/nixpkgs/blob/6ca95ec3ada7039ef28be4681f0313cee024083a/pkgs/development/interpreters/python/python-packages-base.nix#L47
