From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Sun, 22 Jun 2025 14:13:29 +0000
Message-ID: <418688.rc2160361681@nixpkgs.nixlore.dev>
In-Reply-To: <418688.patch.6d046b620a18@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev> <418688.patch.6d046b620a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#discussion_r2160361681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/root/default.nix b/pkgs/development/python-modules/root/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    rmdir $out/${python.sitePackages}
> +    ln -s ${unwrapped}/lib $out/${python.sitePackages}
> +  '';
> +
> +  # We can conveniently check if everything works by trying to import some C++
> +  # namespaces via ROOT. Since these are looked up dynamically in the libraries
> +  # via ROOTs CPython extension, these checks already cover the fragile parts
> +  # of the ROOT python module.

```suggestion
  # Those namespaces are looked up dynamically via ROOTs CPython extension, so these checks cover the most fragile parts of the package
```
