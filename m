From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring-pass: init at 0.9.2
Date: Mon, 29 Jan 2024 08:53:53 +0000
Message-ID: <269409.rc1469257788@nixpkgs.nixlore.dev>
In-Reply-To: <269409.rc1469229527@nixpkgs.nixlore.dev>
References: <269409@nixpkgs.nixlore.dev> <269409.rc1469229527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269409#discussion_r1469257788
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring-pass/default.nix b/pkgs/development/python-modules/keyring-pass/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    repo = "keyring_pass";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-Sf7eDOB3prH2s6BzdBtxewSweC0ibLXVxNHBJRRaJe4=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace keyring_pass/__init__.py \
> +      --replace 'pass_binary = "pass"' 'pass_binary = "${pass}/bin/pass"'

I was right not to know about it, it wasn't there when I started the PR, had to rebase onto `nixos-unstable` ;
