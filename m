From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioopenssl: disable failing network tests
Date: Thu, 15 May 2025 17:34:20 +0000
Message-ID: <406044.rc2091675554@nixpkgs.nixlore.dev>
In-Reply-To: <406044.patch.333e91d1c39f@nixpkgs.nixlore.dev>
References: <406044@nixpkgs.nixlore.dev> <406044.patch.333e91d1c39f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406044#discussion_r2091675554
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioopenssl/default.nix b/pkgs/development/python-modules/aioopenssl/default.nix
> @@ -19,12 +26,23 @@ buildPythonPackage rec {
> [...]
>  
>    pythonImportsCheck = [ "aioopenssl" ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  # Additional tests fail in when built in the Darwin sandbox, but we're
> +  # matching Hydra's behavior here.
> +  disabledTests = lib.optionals stdenv.isDarwin [

```suggestion
  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
```
