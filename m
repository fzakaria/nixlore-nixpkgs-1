From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eventlet: 0.33.3 -> 0.35.2
Date: Tue, 20 Feb 2024 21:19:10 +0000
Message-ID: <290272.rc1496525739@nixpkgs.nixlore.dev>
In-Reply-To: <290272.patch.6f5d20311c3b@nixpkgs.nixlore.dev>
References: <290272@nixpkgs.nixlore.dev> <290272.patch.6f5d20311c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290272#discussion_r1496525739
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

We should probably keep some timeout, but I think we can easily bump it to 20 seconds to be on the safe side for higher load machines.
