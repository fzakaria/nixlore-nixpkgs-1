From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.aiohomeconnect: 0.7.2 -> 0.7.3
Date: Sat, 04 Jan 2025 20:13:14 +0000
Message-ID: <369634.rc1903147834@nixpkgs.nixlore.dev>
In-Reply-To: <369634@nixpkgs.nixlore.dev>
References: <369634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369634#discussion_r1903147834
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
> @@ -60,6 +59,8 @@ buildPythonPackage rec {
>      "tests/jose/test_chacha20.py"
>    ];
>  
> +  disabledTests = lib.optionals (pythonAtLeast "3.13") [ "JWTAccessTokenResourceServerTest" ];

Is there an upstream issue about this being broken in 3.13?
