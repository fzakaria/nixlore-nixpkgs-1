From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fastjet: re-init at 3.4.2.1
Date: Wed, 08 Jan 2025 22:28:20 +0000
Message-ID: <370858.rc1907935074@nixpkgs.nixlore.dev>
In-Reply-To: <370858.patch.c89f023b8dcb@nixpkgs.nixlore.dev>
References: <370858@nixpkgs.nixlore.dev> <370858.patch.c89f023b8dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370858#discussion_r1907935074
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastjet/default.nix b/pkgs/development/python-modules/fastjet/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +        --replace-warn "fastjet._swig" "_fastjet_swig"
> +    done
> +    sed -i src/fastjet/_pyjet.py -e '1iimport _fastjet_swig'
> +  '';
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
