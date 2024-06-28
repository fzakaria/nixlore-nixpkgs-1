From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Fri, 28 Jun 2024 01:48:31 +0000
Message-ID: <308377.rc1658021125@nixpkgs.nixlore.dev>
In-Reply-To: <308377.patch.455314a3f088@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev> <308377.patch.455314a3f088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#discussion_r1658021125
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

```suggestion
    doInstallCheck = attrs.doCheck;
```
Could you clarify this with `attrs`?
I think it is confusing since there is a `doCheck = false` right above it.
