From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cardimpose: init at 0.2.1
Date: Tue, 10 Dec 2024 04:32:49 +0000
Message-ID: <363750.rc1877289813@nixpkgs.nixlore.dev>
In-Reply-To: <363750.patch.247078a22e2c@nixpkgs.nixlore.dev>
References: <363750@nixpkgs.nixlore.dev> <363750.patch.247078a22e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363750#discussion_r1877289813
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cardimpose/default.nix b/pkgs/development/python-modules/cardimpose/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-7GyLTUzWd9cZ8/k+0FfzKW3H2rKZ3NHqkZkNmiQ+Tec=";
> +  };
> +
> +  build-system = [ setuptools ];

```suggestion
  nativeBuildSystem = [
    pypaInstallHook
    setuptoolsBuildHook
  ];
```
If you set `pyproject = false`, you'll need to replace this. Otherwise it's fine
