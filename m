From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brainflow: init at 5.12.1
Date: Sat, 06 Jul 2024 07:55:07 +0000
Message-ID: <324462.rc1667325497@nixpkgs.nixlore.dev>
In-Reply-To: <324462.patch.98978743f31e@nixpkgs.nixlore.dev>
References: <324462@nixpkgs.nixlore.dev> <324462.patch.98978743f31e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324462#discussion_r1667325497
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  buildONNX ? true,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "brainflow";
> +  version = "5.12.1";
> +
> +  # This is done so that language-specific versions of the library can use sourceRoot, avoiding an IFD.

this is not necessary as you are using `brainflow.src.name` in python module 

you probably did it because patches didnt apply when using sourceRoot

you can use something like 

```
  preBuild = ''
    cd python_package
  '';

I've seen several people discourage usage of sourceRoot
```
