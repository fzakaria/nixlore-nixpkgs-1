From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eventlet: 0.33.3 -> 0.35.2
Date: Thu, 22 Feb 2024 22:56:24 +0000
Message-ID: <290272.rc1500037458@nixpkgs.nixlore.dev>
In-Reply-To: <290272.rc1496525739@nixpkgs.nixlore.dev>
References: <290272@nixpkgs.nixlore.dev> <290272.rc1496525739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290272#discussion_r1500037458
X-GitHub-Login: SuperSandro2000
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

> Hydra has a default timeout for the entire build.

Relying on that is not that nice, since it will block the runner for a considerable amount of time.
