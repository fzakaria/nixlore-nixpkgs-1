From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update moto and dependency py-partiql-parser to latest versions
Date: Sun, 26 Nov 2023 19:06:46 +0000
Message-ID: <269922.rc1405461324@nixpkgs.nixlore.dev>
In-Reply-To: <269922.patch.348fb6cba574@nixpkgs.nixlore.dev>
References: <269922@nixpkgs.nixlore.dev> <269922.patch.348fb6cba574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269922#discussion_r1405461324
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
> @@ -95,12 +96,20 @@ buildPythonPackage rec {
> [...]
>      pytestCheckHook
> +    pytest-order
>      pytest-xdist
>    ] ++ passthru.optional-dependencies.all;
>  
> +  # Some tests depend on AWS credentials environment variables to be set.
> +  AWS_ACCESS_KEY_ID = "ak";
> +  AWS_SECRET_ACCESS_KEY = "sk";

```suggestion
  # Some tests depend on AWS credentials environment variables to be set.
  env.AWS_ACCESS_KEY_ID = "ak";
  env.AWS_SECRET_ACCESS_KEY = "sk";
```

We prefer explicitly leaking things into the environment for a while now.
