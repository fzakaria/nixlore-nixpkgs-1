From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Wed, 01 May 2024 11:09:37 +0000
Message-ID: <307838.rc1586186879@nixpkgs.nixlore.dev>
In-Reply-To: <307838.rc1585551365@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev> <307838.rc1585551365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#discussion_r1586186879
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt-2-simple/default.nix b/pkgs/development/python-modules/gpt-2-simple/default.nix
> @@ -15,8 +15,6 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ regex requests tqdm numpy toposort tensorflow ];
>  
> -  dontCheck = true; # no tests in upstream

> `doCheck` should be false in [`pkgs/development/interpreters/python/mk-python-derivation.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L147) as [`doCheckByDefault`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/config.nix#L53) uses [`mkMassRebuild`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/config.nix#L22), which defaults to `false`.

The way `mk-python-derivation.nix` handles this build helper argument is confusing. It seems to default it `false`, but effectively [default it to `true`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L312) when specifying the `doInstallCheck` derivation attribute.
