From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Thu, 24 Oct 2024 19:09:35 +0000
Message-ID: <350654.rc1815577271@nixpkgs.nixlore.dev>
In-Reply-To: <350654.rc1815310011@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev> <350654.rc1815310011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#discussion_r1815577271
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

Doesn't that bring `python311Packages.ruff` which might be needed by python3.11 dependencies?
