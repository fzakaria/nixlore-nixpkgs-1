From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykickstart: init at 3.62
Date: Thu, 13 Feb 2025 09:17:21 +0000
Message-ID: <381653.rc1954120401@nixpkgs.nixlore.dev>
In-Reply-To: <381653.rc1954060379@nixpkgs.nixlore.dev>
References: <381653@nixpkgs.nixlore.dev> <381653.rc1954060379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381653#discussion_r1954120401
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pykickstart/package.nix b/pkgs/by-name/py/pykickstart/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    requests
> +  ];
> +
> +  nativeBuildInputs = [
> +    gettext
> +    git
> +  ];
> +

Thanks for clarifying!
In this case, you do not have to.
Can at least a subset of the tests can be run without those two dependencies?
If so, do run the test and use `disabledTests` and `disabledTestPaths` to skip the failing tests.

Otherwise, explicitly add
```nix
# Tests require foo and bar which are not packaged in nixpkgs
doCheck = false;
```
