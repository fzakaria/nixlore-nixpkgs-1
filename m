From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cyclonedds-python: init at 0.10.5
Date: Sun, 23 Jun 2024 19:42:43 +0000
Message-ID: <322015.rc1650170455@nixpkgs.nixlore.dev>
In-Reply-To: <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
References: <322015@nixpkgs.nixlore.dev> <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322015#discussion_r1650170455
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclonedds-python/default.nix b/pkgs/development/python-modules/cyclonedds-python/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pytest-cov
> +    pytest-mock
> +    pytest-asyncio
> +  ];
> +
> +  env.CYCLONEDDS_HOME = "${cyclonedds.out}";
> +
> +  pipInstallFlags = [ "--no-binary" ];

```suggestion
```

The build process is not using pip, since you enabled the PEP517 based build process through `pyproject = true`. It uses `pyproject-hooks`, `build` and `installer`.
