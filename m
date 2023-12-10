From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Sun, 10 Dec 2023 20:39:58 +0000
Message-ID: <272997.rc1421812945@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.168f0d503472@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.168f0d503472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1421812945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf4/default.nix b/pkgs/development/python-modules/dnf4/default.nix
> @@ -10,12 +10,16 @@
> [...]
>  
> +let
> +  pyMajor = lib.head (lib.splitString [ "." ] python.version);
> +in
> +
>  buildPythonPackage rec {
> -  pname = "dnf4";
> +  pname = "dnf4-unwrapped";

```suggestion
  pname = "dnf4";
```
we should probably rather change the wrappers name
