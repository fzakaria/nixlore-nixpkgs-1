From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring-pass: init at 0.9.2
Date: Mon, 27 Nov 2023 02:58:01 +0000
Message-ID: <269409.rc1405568595@nixpkgs.nixlore.dev>
In-Reply-To: <269409.patch.6734bc99f7c5@nixpkgs.nixlore.dev>
References: <269409@nixpkgs.nixlore.dev> <269409.patch.6734bc99f7c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269409#discussion_r1405568595
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring-pass/default.nix b/pkgs/development/python-modules/keyring-pass/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    # initialize password store
> +    pass init test@example.com
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # added `__init__` due to: No module named keyring_pass.__main__; 'keyring_pass' is a package and cannot be directly executed

Does it help if we `rm -r keyring_pass` first and add `$out/...` to `$PYTHONPATH`?
