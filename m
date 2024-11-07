From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Thu, 07 Nov 2024 09:56:58 +0000
Message-ID: <347825.rc1832389556@nixpkgs.nixlore.dev>
In-Reply-To: <347825.patch.3bbabb4932e2@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.patch.3bbabb4932e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1832389556
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    inherit offlineCache;
> +    tests = nixosTests.actual;
> +    passthru.updateScript = nix-update-script { };

```suggestion
    updateScript = nix-update-script { };
```
should probably not be `passthru.passthru.updateScript`
