From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bidict: overwrite bundled pytest.ini
Date: Tue, 02 Apr 2024 11:23:48 +0000
Message-ID: <300044.rc1547673646@nixpkgs.nixlore.dev>
In-Reply-To: <300044.patch.ba4f6569d258@nixpkgs.nixlore.dev>
References: <300044@nixpkgs.nixlore.dev> <300044.patch.ba4f6569d258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300044#discussion_r1547673646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bidict/default.nix b/pkgs/development/python-modules/bidict/default.nix
> @@ -36,12 +36,11 @@ buildPythonPackage rec {
> [...]
> -    # options to run additional integration tests that are overkill for our purposes.
> -    "-c"
> -    "/dev/null"
> -  ];
> +  # Overwrite the bundled pytest.ini, which adds options to run additional integration
> +  # tests that are overkill for our purposes.
> +  preBuild = ''
> +    echo > pytest.ini

```suggestion
  preCheck = ''
    rm pytest.ini
```
