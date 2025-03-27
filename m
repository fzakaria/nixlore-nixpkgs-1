From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.setuptools-scm: roll back tomli for < 3.11 support
Date: Thu, 27 Mar 2025 11:16:34 +0000
Message-ID: <393122.rc2016279100@nixpkgs.nixlore.dev>
In-Reply-To: <393122.patch.30c407a961bd@nixpkgs.nixlore.dev>
References: <393122@nixpkgs.nixlore.dev> <393122.patch.30c407a961bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393122#discussion_r2016279100
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
> @@ -28,6 +28,11 @@ buildPythonPackage rec {
>      hash = "sha256-oYOWobwCGcl00adGErEfnc4NW9ix3FXGX2rH/WCejCg=";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'tomli<=2.0.2' 'tomli'
> +  '';

```suggestion
  postPatch = if (pythonOlder "3.11") then ''
    substituteInPlace pyproject.toml \
      --replace-fail 'tomli<=2.0.2' 'tomli'
  '' else null;
```
Last iteration of the fix, I hope :)
