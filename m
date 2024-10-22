From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bayesian-optimization: 1.5.1 -> 2.0.0
Date: Tue, 22 Oct 2024 21:56:49 +0000
Message-ID: <350515.rc1811492666@nixpkgs.nixlore.dev>
In-Reply-To: <350515.patch.fc31ac4bed7b@nixpkgs.nixlore.dev>
References: <350515@nixpkgs.nixlore.dev> <350515.patch.fc31ac4bed7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350515#discussion_r1811492666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
> @@ -49,14 +52,15 @@ buildPythonPackage rec {
> [...]
> -  meta = with lib; {
> -    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
> +  __darwinAllowLocalNetworking = true;
> +
> +  meta = {
>      description = ''
>        A Python implementation of global optimization with gaussian processes
>      '';

```suggestion
    description = "Python implementation of global optimization with gaussian processes";
```
