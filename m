From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Sun, 10 Dec 2023 20:37:55 +0000
Message-ID: <272997.rc1421812648@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.d3ecf9002efc@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.d3ecf9002efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1421812648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -617,7 +617,11 @@ with pkgs;
>  
>    dec-decode = callPackage ../development/tools/dec-decode { };
>  
> -  dnf4 =  with python3Packages; toPythonApplication dnf4;
> +  dnf-plugins-core =  with python3Packages; toPythonApplication dnf-plugins-core;
> +
> +  dnf4-unwrapped =  with python3Packages; toPythonApplication dnf4-unwrapped;
> +

```suggestion
```
since we have the package in python3Packages already, we don't need that or can expose it via passthru as unwrapped
