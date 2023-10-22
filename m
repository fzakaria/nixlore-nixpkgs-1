From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.streaming-form-data: 1.8.1 -> 1.13.0
Date: Sun, 22 Oct 2023 13:31:50 +0000
Message-ID: <262705.rc1367906981@nixpkgs.nixlore.dev>
In-Reply-To: <262705.patch.010d33ac5a44@nixpkgs.nixlore.dev>
References: <262705@nixpkgs.nixlore.dev> <262705.patch.010d33ac5a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262705#discussion_r1367906981
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streaming-form-data/default.nix b/pkgs/development/python-modules/streaming-form-data/default.nix
> @@ -1,23 +1,23 @@
> [...]
>  
>    nativeBuildInputs = [ cython ];
>  
> -  propagatedBuildInputs = [ requests-toolbelt ];
> +  propagatedBuildInputs = [ smart-open ];
>  
> -  nativeCheckInputs = [ numpy pytest ];
> +  nativeCheckInputs = [ pytest moto requests-toolbelt ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook moto requests-toolbelt ];
```

And drop the custom `checkPhase`.
