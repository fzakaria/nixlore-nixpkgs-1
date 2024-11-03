From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arouteserver: init at 1.23.1
Date: Sun, 03 Nov 2024 15:59:49 +0000
Message-ID: <353218.rc1827012890@nixpkgs.nixlore.dev>
In-Reply-To: <353218.patch.acb1661f74d5@nixpkgs.nixlore.dev>
References: <353218@nixpkgs.nixlore.dev> <353218.patch.acb1661f74d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353218#discussion_r1827012890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aggregate6/default.nix b/pkgs/development/python-modules/aggregate6/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # py-radix-sr is a fork, with fixes
> +  postPatch = ''
> +    substituteInPlace setup.py --replace-fail 'py-radix==0.10.0' 'py-radix-sr'
> +  '';
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  propagatedBuildInputs = [ py-radix-sr ];

```suggestion
  build-system = [ setuptools ];

  dependencies = [ py-radix-sr ];
```
