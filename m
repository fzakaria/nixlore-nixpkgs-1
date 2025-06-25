From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Wed, 25 Jun 2025 11:48:10 +0000
Message-ID: <419487.rc2166522959@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2166522959
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +      package_dir=package_dir,
> +      packages=[
> +        f"{package_prefix}.{package_suffix}"
> +        for package_prefix, where in package_dir.items()
> +        for package_suffix in find_namespace_packages(where=where)
> +      ],
> +      install_requires=[
> +        ${lib.concatStringsSep ", " (map (dependency: "'${dependency.pname}'") dependencies)}

This can be simplified using `concatMapStringsSep`:

```suggestion
        ${lib.concatMapStringsSep ", " (dependency: "'${dependency.pname}'") dependencies)}
```

or take advantage of JSON strings being compatible with python strings:

```suggestion
        ${lib.concatMapStringsSep ", " (dependency: builtins.toJSON dependency.pname) dependencies)}
```

or (my favourite), JSON string-arrays are also valid python syntax:

```
install_requires=${builtins.toJSON (builtins.catAttrs "pname" dependencies)}
```
