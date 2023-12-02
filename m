From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Sat, 02 Dec 2023 20:42:06 +0000
Message-ID: <267296.rc1412868717@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc1412848752@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc1412848752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r1412868717
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -3,12 +3,42 @@
>  let
>    tests =
>      let
> -      p = pkgs.python3Packages.xpybutil.overridePythonAttrs (_: { dontWrapPythonPrograms = true; });
> +      inherit (pkgsAllowingBroken.python3Packages) pillow xpybutil;

> Is the choice important here? If so I would use something like pip or maybe cryptography but not an orchide like pillow or xpyutil.

`xpyutil` appears in a previous test case, and `pillow` is one of its dependencies. There's no special reason to choose them. `pip` and `cryptography` sounds like a better idea, as they are not expected to break.
