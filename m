From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] home-assistant: 2025.1.2 -> 2025.1.3
Date: Tue, 21 Jan 2025 02:56:35 +0000
Message-ID: <375408.rc1923001090@nixpkgs.nixlore.dev>
In-Reply-To: <375408.patch.51f08bc0c7b1@nixpkgs.nixlore.dev>
References: <375408@nixpkgs.nixlore.dev> <375408.patch.51f08bc0c7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375408#discussion_r1923001090
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deebot-client/default.nix b/pkgs/development/python-modules/deebot-client/default.nix
> @@ -30,17 +31,31 @@ buildPythonPackage rec {
> [...]
>      tag = version;
> -    hash = "sha256-qnXDr8+e13/VMFhFBbQJPdct5MjHwcBkLl+fo8xaEgY=";
> +    hash = "sha256-G8NLirz81+b2YJBvxmfCEPpy2M9MMvs3n6JmdXR+3oc=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";

```suggestion
    inherit pname version src;
```
