From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Sat, 02 Dec 2023 18:12:49 +0000
Message-ID: <267296.rc1412848780@nixpkgs.nixlore.dev>
In-Reply-To: <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r1412848780
X-GitHub-Login: SuperSandro2000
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
> +      applyOverridePythonAttrs = p: p.overridePythonAttrs (_: {dontWrapPythonPrograms = true; });
> +      revertOverridePythonAttrs = p: p.overridePythonAttrs (_: {dontWrapPythonPrograms = false; });

```suggestion
      applyOverridePythonAttrs = p: p.overridePythonAttrs (_: { dontWrapPythonPrograms = true; });
      revertOverridePythonAttrs = p: p.overridePythonAttrs (_: { dontWrapPythonPrograms = false; });
```
