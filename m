From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: add installCheckPhase
Date: Sat, 26 Apr 2025 16:33:30 +0000
Message-ID: <402056.rc2061483325@nixpkgs.nixlore.dev>
In-Reply-To: <402056.patch.579e66c5f1df@nixpkgs.nixlore.dev>
References: <402056@nixpkgs.nixlore.dev> <402056.patch.579e66c5f1df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402056#discussion_r2061483325
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -34,6 +35,30 @@ let
> [...]
> +        cd "$tmpDir"
> +      '';
> +      # Prevent schema unmatching errors
> +      # See https://github.com/NixOS/nixpkgs/pull/369415#issuecomment-2566112144 for detail
> +      installCheckPhase = ''
> +        runHook preInstallCheck
> +
> +        dprint check --allow-no-files --plugins "$out/plugin.wasm"

```suggestion

        mkdir empty && cd empty
        dprint check --allow-no-files --plugins "$out/plugin.wasm"
```
