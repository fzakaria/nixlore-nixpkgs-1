From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/victoriametrics: Add ability to pass basicAuthPassword file
Date: Wed, 02 Jul 2025 14:06:21 +0000
Message-ID: <370996.rc2180158531@nixpkgs.nixlore.dev>
In-Reply-To: <370996.patch.7618a36ab389@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev> <370996.patch.7618a36ab389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996#discussion_r2180158531
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -130,6 +144,16 @@ in
> [...]
>  
>    config = lib.mkIf cfg.enable {
> +
> +    assertions = [
> +      {
> +        assertion =
> +          (cfg.basicAuthUsername != null && cfg.basicAuthPasswordFile == null)
> +          || (cfg.basicAuthUsername == null && cfg.basicAuthPasswordFile != null);

The assertion is expected to return `True` for valid parameters, not the reverse.

Currently the nixosTests failed to build:

```
$ nix-build -A nixosTests.victoriametrics.remote-write
......
       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - Both basicAuthUsername and basicAuthPasswordFile must be set together to enable basicAuth functionality, or neither should be set.
```

```suggestion
          (cfg.basicAuthUsername == null && cfg.basicAuthPasswordFile == null)
          || (cfg.basicAuthUsername != null && cfg.basicAuthPasswordFile != null);
```
