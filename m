From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-anymail: fix package
Date: Wed, 20 Dec 2023 17:21:10 +0000
Message-ID: <272050.rc1432988771@nixpkgs.nixlore.dev>
In-Reply-To: <272050.patch.1bd1b47005de@nixpkgs.nixlore.dev>
References: <272050@nixpkgs.nixlore.dev> <272050.patch.1bd1b47005de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272050#discussion_r1432988771
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
> @@ -23,28 +24,27 @@ buildPythonPackage rec {
> [...]
> -    "test_no_debug_logging"
> -  ];
> +  passthru.optional-dependencies = {
> +    amazon-ses = [ boto3 ];
> +  };
>  
> -  pythonImportsCheck = [ "anymail" ];
> +  checkPhase = "CONTINUOUS_INTEGRATION=1 python runtests.py";

```suggestion
  checkPhase = ''
    runHook preCheck
    CONTINUOUS_INTEGRATION=1 python runtests.py
    runHook postCheck
  '';
```
