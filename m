From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Tue, 01 Dec 2026 18:13:59 +0000
Message-ID: <405028.rc4758753907@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.7f1c504836fe@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.7f1c504836fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r4758753907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phidget22/default.nix b/pkgs/development/python-modules/phidget22/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      --replace-fail 'cdll.LoadLibrary("libphidget22.so.0")' \
> +                     'cdll.LoadLibrary("${lib.getLib libphidget22}/lib/libphidget22.so.0")'
> +  '';
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "Phidget22" ];
> +

We have no tests here, right?
