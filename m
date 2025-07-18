From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cocotb: Ensure the required dynamic libraries are stated
Date: Fri, 18 Jul 2025 21:13:22 +0000
Message-ID: <419599.rc2216929071@nixpkgs.nixlore.dev>
In-Reply-To: <419599.patch.794348a645f2@nixpkgs.nixlore.dev>
References: <419599@nixpkgs.nixlore.dev> <419599.patch.794348a645f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419599#discussion_r2216929071
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
> @@ -46,6 +47,14 @@ buildPythonPackage rec {
>      substituteInPlace setup.py --replace "'cocotb-bus<1.0'" ""
>    '';
> 
> +  # cocotb uses dlopen so that it's dynamic libraries are python version agnostic.
> +  # Here we patch its dynamic libraries to make sure the correct libpython is found and used.
> +  preFixup = ''

`.so` does not apply to darwin

```suggestion
  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
```
