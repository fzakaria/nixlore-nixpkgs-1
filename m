From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Sun, 03 Dec 2023 09:35:47 +0000
Message-ID: <267296.rc1413035061@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc1412848752@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc1412848752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r1413035061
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

Addressed.
