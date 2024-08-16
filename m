From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.array-api-compat: init at 1.8
Date: Fri, 16 Aug 2024 09:17:33 +0000
Message-ID: <334997.rc1719586296@nixpkgs.nixlore.dev>
In-Reply-To: <334997.patch.e6fe536a0c42@nixpkgs.nixlore.dev>
References: <334997@nixpkgs.nixlore.dev> <334997.patch.e6fe536a0c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334997#discussion_r1719586296
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-api-compat/default.nix b/pkgs/development/python-modules/array-api-compat/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    runHook preCheck
> +    python -m pytest -k 'not cupy'
> +    runHook postCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

https://github.com/NixOS/nixpkgs/issues/208242
