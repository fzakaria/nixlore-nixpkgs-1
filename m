From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Tue, 02 Jul 2024 14:10:53 +0000
Message-ID: <308377.rc1662612572@nixpkgs.nixlore.dev>
In-Reply-To: <308377.rc1658021125@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev> <308377.rc1658021125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#discussion_r1662612572
X-GitHub-Login: natsukium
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

Hmmm, indeed, `attrs` seems to be empty, as @TomaSajt pointed out at the beginning.
Then I think `attrs.doCheck or true` would be easier to understand.

The confusion was originally caused by the fact that the argument, `doCheck`, actually evaluates to true even though it defaults to false, right?
Do we need to change this here?
