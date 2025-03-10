From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnamer: 2.5.4 -> 2.5.5
Date: Mon, 10 Mar 2025 19:48:38 +0000
Message-ID: <357983.rc1987923601@nixpkgs.nixlore.dev>
In-Reply-To: <357983.patch.b17fd7b4eedf@nixpkgs.nixlore.dev>
References: <357983@nixpkgs.nixlore.dev> <357983.patch.b17fd7b4eedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357983#discussion_r1987923601
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
> @@ -1,31 +1,40 @@
> [...]
> -    guessit
> +    teletype
>    ];
>  
> -  patches = [
> -    # requires specific old versions of dependencies which have been updated in nixpkgs
> -    ./remove_requirements.patch
> +  pythonRelaxDeps = true;

I tried specifying the packages that needed this, but even when I specified `requests-cache` and `setuptools-scm` it failed here:

```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mnamer-2.5.5-py3-none-any.whl
  - requests-cache~=0.9.7 not satisfied by version 1.2.1
  - setuptools-scm~=7.1.0 not satisfied by version 8.1.0
```
