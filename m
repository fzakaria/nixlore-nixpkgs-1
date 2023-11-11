From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microbin: import few fixes from PRs
Date: Sat, 11 Nov 2023 19:14:05 +0000
Message-ID: <266554.rc1390273228@nixpkgs.nixlore.dev>
In-Reply-To: <266554.patch.3c28c4ea38cc@nixpkgs.nixlore.dev>
References: <266554@nixpkgs.nixlore.dev> <266554.patch.3c28c4ea38cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266554#discussion_r1390273228
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/microbin/default.nix b/pkgs/servers/microbin/default.nix
> @@ -1,11 +1,13 @@
> [...]
> +, lib
>  , oniguruma
>  , openssl
> +, pkg-config
> +, rustPlatform
>  , stdenv
> -, darwin
> +, noPatches ? false

Equivalent functionality to setting `dontPatch = true;`, and it prolly makes more sense to just have the maintainers decide whether the patches are good & worth applying in general or not.

```suggestion
```

Edit:
Link to manual: https://nixos.org/manual/nixpkgs/stable/#var-stdenv-dontPatch
Code that uses it: https://github.com/NixOS/nixpkgs/blob/3a520f8f3b9e3537502e73e0bff5a059856ff6b1/pkgs/stdenv/generic/setup.sh#L1567-L1569
