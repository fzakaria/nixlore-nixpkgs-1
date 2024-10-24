From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Thu, 24 Oct 2024 22:39:38 +0000
Message-ID: <350654.rc1815779652@nixpkgs.nixlore.dev>
In-Reply-To: <350654.rc1815310011@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev> <350654.rc1815310011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#discussion_r1815779652
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13901,6 +13901,10 @@ self: super: with self; {
>  
>    rubymarshal = callPackage ../development/python-modules/rubymarshal { };
>  
> +  ruff = toPythonModule (pkgs.ruff.override {

Yes, this is required to build a python module that depends on ruff.

See `python311Packages.pytest-ruff` in https://github.com/NixOS/nixpkgs/pull/350635
