From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: 6.58 -> 7.21.01
Date: Thu, 20 Feb 2025 17:26:55 +0000
Message-ID: <369799.rc1964056253@nixpkgs.nixlore.dev>
In-Reply-To: <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
References: <369799@nixpkgs.nixlore.dev> <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369799#discussion_r1964056253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -41,27 +47,23 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    cp gam.py $out/bin/gam
> -    mkdir -p $out/${python3.sitePackages}
> -    cp -r gam $out/${python3.sitePackages}
> -    runHook postInstall
> +  postPatch = ''
> +    cp ../README.md readme.md
> +    substituteInPlace setup.cfg \
> +      --replace "version = attr: gam.var.GAM_VERSION" "version = ${version}" \

```suggestion
      --replace-fail "version = attr: gam.var.GAM_VERSION" "version = ${version}" \
```
