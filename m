From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grap: fix build
Date: Sun, 27 Oct 2024 15:23:40 +0000
Message-ID: <350401.rc1818123464@nixpkgs.nixlore.dev>
In-Reply-To: <350401.patch.017ff7e49610@nixpkgs.nixlore.dev>
References: <350401@nixpkgs.nixlore.dev> <350401.patch.017ff7e49610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350401#discussion_r1818123464
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grap/package.nix b/pkgs/by-name/gr/grap/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    substituteInPlace src/tools/setup.py --replace-fail "distutils.core" "setuptools"
> +  '';
> +
> +  postInstall = ''
> +    substituteInPlace $out/bin/grap --replace-fail "/usr/bin/env python3" "${lib.getExe python3Packages.python}"
> +    wrapProgram $out/bin/grap --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}"
> +

```suggestion
```

Should not be necessary now
