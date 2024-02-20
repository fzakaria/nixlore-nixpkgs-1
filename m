From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eventlet: 0.33.3 -> 0.35.2
Date: Tue, 20 Feb 2024 21:24:48 +0000
Message-ID: <290272.rc1496533895@nixpkgs.nixlore.dev>
In-Reply-To: <290272.rc1496525739@nixpkgs.nixlore.dev>
References: <290272@nixpkgs.nixlore.dev> <290272.rc1496525739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290272#discussion_r1496533895
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
> @@ -50,8 +42,14 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace tests/__init__.py \
> +      --replace-fail "TEST_TIMEOUT = 2" "TEST_TIMEOUT = None"

Why? The tests succeed without the timeout and Hydra has a default timeout for the entire build.
If we don't disable the timeout completely I'd rather leave it at upstream's default value.
