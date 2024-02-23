From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdkmanager: 0.6.5 -> 0.6.6
Date: Fri, 23 Feb 2024 18:16:13 +0000
Message-ID: <289284.rc1501019293@nixpkgs.nixlore.dev>
In-Reply-To: <289284.patch.06e83aaa4e3b@nixpkgs.nixlore.dev>
References: <289284@nixpkgs.nixlore.dev> <289284.patch.06e83aaa4e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289284#discussion_r1501019293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sdkmanager/default.nix b/pkgs/development/python-modules/sdkmanager/default.nix
> @@ -24,7 +25,13 @@ buildPythonPackage rec {
> [...]
>      requests
> -  ];
> +  ] ++ requests.optional-dependencies.socks ++ (lib.optionals (!pythonOlder "3.12") [
> +    looseversion
> +  ]);
> +
> +  postPatch = lib.optionalString (!pythonOlder "3.12") ''
> +    substituteInPlace sdkmanager.py --replace-fail 'distutils.version' 'looseversion'

```suggestion
  ] ++ requests.optional-dependencies.socks
    ++ lib.optionals (pythonAtLeast "3.12") [
    looseversion
  ];

  postPatch = lib.optionalString (pythonAtLeast "3.12") ''
    substituteInPlace sdkmanager.py \
      --replace-fail 'distutils.version' 'looseversion'
```
