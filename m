From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmitry: init at 1.3a-unstable-2020-06-22
Date: Sat, 10 Feb 2024 16:50:34 +0000
Message-ID: <287585.rc1485197747@nixpkgs.nixlore.dev>
In-Reply-To: <287585.patch.2d20430493d5@nixpkgs.nixlore.dev>
References: <287585@nixpkgs.nixlore.dev> <287585.patch.2d20430493d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287585#discussion_r1485197747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmitry/package.nix b/pkgs/by-name/dm/dmitry/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = toString [ "-fcommon" ];
> +
> +  meta = with lib; {
> +    description = "Deepmagic Information Gathering Tool";
> +    mainProgram = "dmitry";
> +    homepage = "https://github.com/jaygreig86/dmitry";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.linux;
```

> src/dmitry.c:37:17: error: call to undeclared library function 'exit' with type 'void (int) __attribute__((noreturn))'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
