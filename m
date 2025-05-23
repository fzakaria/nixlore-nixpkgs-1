From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyrender: use llvmpipeHook
Date: Fri, 23 May 2025 20:23:56 +0000
Message-ID: <409603.rc2105368694@nixpkgs.nixlore.dev>
In-Reply-To: <409603.patch.f443d8a56e90@nixpkgs.nixlore.dev>
References: <409603@nixpkgs.nixlore.dev> <409603.patch.f443d8a56e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409603#discussion_r2105368694
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrender/default.nix b/pkgs/development/python-modules/pyrender/default.nix
> @@ -77,10 +79,16 @@ buildPythonPackage rec {
> [...]
>    env.PYOPENGL_PLATFORM = "egl"; # enables headless rendering during check
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs =
> +    [
> +      pytestCheckHook
> +    ]
> +    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [

Or use `lib.meta.availableOn`?
