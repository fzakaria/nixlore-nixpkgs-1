From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Sat, 29 Jun 2024 18:03:02 +0000
Message-ID: <308377.rc1659924352@nixpkgs.nixlore.dev>
In-Reply-To: <308377.rc1658021125@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev> <308377.rc1658021125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#discussion_r1659924352
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -309,7 +309,8 @@ let
>  
>      # Python packages don't have a checkPhase, only an installCheckPhase
>      doCheck = false;
> -    doInstallCheck = attrs.doCheck or true;
> +    # The doCheck argument determines the doInstallCheck attribute.
> +    doInstallCheck = doCheck;

> Could you clarify this with `attrs`?

`attrs` does not consider the default value given by the set pattern of the build helper. It would be confusing to set a default value in the set pattern (`{ doCheck ? true, ... }`) but shadow it with another default when accessing (`doInstallCheck = attrs.doCheck or true`).
