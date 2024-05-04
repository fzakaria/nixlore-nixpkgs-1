From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emilua: 0.6.0 -> 0.7.2
Date: Sat, 04 May 2024 02:54:54 +0000
Message-ID: <308155.rc1589862546@nixpkgs.nixlore.dev>
In-Reply-To: <308155.patch.1f44a4b6abc1@nixpkgs.nixlore.dev>
References: <308155@nixpkgs.nixlore.dev> <308155.patch.1f44a4b6abc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308155#discussion_r1589862546
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -90,7 +93,17 @@ stdenv.mkDerivation rec {
> [...]
> +  doCheck = true;
> +
> +  # Skipped test: libpsx
> +  # Known issue with no-new-privs disabled in the Nix build environment.
> +  checkPhase = ''
> +  runHook preCheck
> +    meson test --print-errorlogs --no-suite libpsx
> +  runHook postCheck

```suggestion
    runHook preCheck
    meson test --print-errorlogs --no-suite libpsx
    runHook postCheck
```
