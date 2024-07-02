From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Tue, 02 Jul 2024 15:29:43 +0000
Message-ID: <308377.rc1662752995@nixpkgs.nixlore.dev>
In-Reply-To: <308377.rc1658021125@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev> <308377.rc1658021125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#discussion_r1662752995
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

> Hmmm, indeed, `attrs` seems empty, as @TomaSajt pointed out at the beginning. Then I think `attrs.doCheck or true` would be easier to understand.

It still shadows the default set by the set pattern, but it sounds like an acceptable trade-off, considering the increased readability.

IMO, the root cause of the readability issue is the choice to specify the `doInstallCheck` attribute with the `doCheck` argument. In subsequent PR, I propose unifying the name (as `doInstallCheck`).
