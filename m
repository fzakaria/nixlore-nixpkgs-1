From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyipopt: init at 1.5.0
Date: Tue, 19 Nov 2024 08:19:05 +0000
Message-ID: <349036.rc1847873408@nixpkgs.nixlore.dev>
In-Reply-To: <349036.rc1826345293@nixpkgs.nixlore.dev>
References: <349036@nixpkgs.nixlore.dev> <349036.rc1826345293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349036#discussion_r1847873408
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyipopt/default.nix b/pkgs/development/python-modules/cyipopt/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  buildInputs = [ ipopt ];
> +
> +  build-system = [
> +    cython
> +    numpy

Build-time dependencies and runtime dependencies are different, so numpy must be added to each input.
https://github.com/mechmotum/cyipopt/blob/9fe5b202d51294bfcc7b0d20d560eea49b2c344b/pyproject.toml#L2
