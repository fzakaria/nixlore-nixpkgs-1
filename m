From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sphinxcontrib-ditaa: init at 1.0.2
Date: Sun, 12 May 2024 02:02:05 +0000
Message-ID: <309426.rc1597535123@nixpkgs.nixlore.dev>
In-Reply-To: <309426.patch.197d6261ebf8@nixpkgs.nixlore.dev>
References: <309426@nixpkgs.nixlore.dev> <309426.patch.197d6261ebf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309426#discussion_r1597535123
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-V/LhOwWbOP3olYC+ypFqxsp0VrLXBsPd6p3UiQ5fW9M=";
> +  };
> +
> +  # setuptools: need to fetch this dep on behalf of build
> +  #             triggered by pyproject=true
> +  dependencies = [ setuptools sphinx ditaa ];

```suggestion 
  build-system = [ setuptools ];

  dependencies = [ sphinx ditaa ];
```
`setuptools` should go to `build-system`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
