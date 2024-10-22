From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gymnasium: 0.29.1 -> 1.0.0
Date: Tue, 22 Oct 2024 16:08:49 +0000
Message-ID: <313379.rc1811016895@nixpkgs.nixlore.dev>
In-Reply-To: <313379.patch.e9b2fba5090b@nixpkgs.nixlore.dev>
References: <313379@nixpkgs.nixlore.dev> <313379.patch.e9b2fba5090b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313379#discussion_r1811016895
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
> @@ -69,20 +76,28 @@ buildPythonPackage rec {
>    doCheck = !stdenv.hostPlatform.isDarwin;
>  
>    disabledTestPaths = [
> -    # mujoco is required for those tests but the mujoco python bindings are not packaged in nixpkgs.
> +    # Unpackaged `mujoco-py` (Openai's mujoco) is required for those tests.

```suggestion
    # Unpackaged `mujoco-py` (Openai's mujoco) is required for these tests.
```
since we're editing this line anyways
