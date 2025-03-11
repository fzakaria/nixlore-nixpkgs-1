From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etterna: init at 0.74.3
Date: Tue, 11 Mar 2025 21:22:39 +0000
Message-ID: <389089.rc1990145372@nixpkgs.nixlore.dev>
In-Reply-To: <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev> <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089#discussion_r1990145372
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  cmakeFlags = lib.optionals (!enableCrashpad) [ "-D WITH_CRASHPAD=OFF" ];
> +
> +  meta = with lib; {
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ alikindsys ];
> +    mainProgram = "etterna";
> +  };

```suggestion
  meta = {
    description = "Advanced cross-platform rhythm game focused on keyboard play";
    homepage = "https://etternaonline.com/";
    changelog = "https://github.com/etternagame/etterna/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ alikindsys ];
    mainProgram = "etterna";
  };
```
