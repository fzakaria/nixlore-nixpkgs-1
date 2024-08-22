From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.array-api-compat: init at 1.8
Date: Thu, 22 Aug 2024 09:52:39 +0000
Message-ID: <334997.rc1726738619@nixpkgs.nixlore.dev>
In-Reply-To: <334997.patch.e6fe536a0c42@nixpkgs.nixlore.dev>
References: <334997@nixpkgs.nixlore.dev> <334997.patch.e6fe536a0c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334997#discussion_r1726738619
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-api-compat/default.nix b/pkgs/development/python-modules/array-api-compat/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  # CUDA (used via cupy) is not available in the testing sandbox
> +  checkPhase = ''
> +    runHook preCheck
> +    python -m pytest -k 'not cupy'
> +    runHook postCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

We don't need such a simple update script because the python builder has its own updateScript.
https://github.com/NixOS/nixpkgs/blob/0b6c394f3abcb6cd7bd4f745607f56dce7dadbfe/pkgs/development/interpreters/python/mk-python-derivation.nix#L218-L224
