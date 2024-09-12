From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turtle: fix build by relax pygit2 dependency
Date: Thu, 12 Sep 2024 17:58:36 +0000
Message-ID: <341400.rc1757333556@nixpkgs.nixlore.dev>
In-Reply-To: <341400.patch.8ed7f0351438@nixpkgs.nixlore.dev>
References: <341400@nixpkgs.nixlore.dev> <341400.patch.8ed7f0351438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341400#discussion_r1757333556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turtle/package.nix b/pkgs/by-name/tu/turtle/package.nix
> @@ -41,6 +41,9 @@ python3Packages.buildPythonApplication rec {
>      dbus-python
>    ];
>  
> +  # Upstream requiring pygit2==1.14.1
> +  pythonRelaxDeps = [ "pygit2" ];
> +
>    postInstall = ''
>      python ./install.py install

```suggestion
    ${python3Packages.python.interpreter} ./install.py install
```
or even `pythonOnBuildForHost.interpreter`.
