From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-fontconfig: fix build
Date: Sun, 26 May 2024 02:24:37 +0000
Message-ID: <314731.rc1615002101@nixpkgs.nixlore.dev>
In-Reply-To: <314731.patch.66fd70a9faa3@nixpkgs.nixlore.dev>
References: <314731@nixpkgs.nixlore.dev> <314731.patch.66fd70a9faa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314731#discussion_r1615002101
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fontconfig/default.nix b/pkgs/development/python-modules/python-fontconfig/default.nix
> @@ -25,6 +26,16 @@ buildPythonPackage rec {
> [...]
>    nativeBuildInputs = [ cython ];
>  
> +  patches = [
> +    # distutils has been removed since python 3.12
> +    # See https://github.com/vayn/python-fontconfig/pull/10
> +    (fetchpatch {
> +      name = "no-distutils.patch";
> +      url = "https://github.com/vayn/python-fontconfig/pull/10/commits/15e1a72c90e93a665569e0ba771ae53c7c8020c8.patch";

```suggestion
      url = "https://github.com/vayn/python-fontconfig/commit/15e1a72c90e93a665569e0ba771ae53c7c8020c8.patch";
```

i don't think `https://github.com/vayn/python-fontconfig/pull/10/commits/15e1a72c90e93a665569e0ba771ae53c7c8020c8.patch` is stable if rebased.
