From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-critic: init at 0.11.0
Date: Thu, 04 Jan 2024 12:46:30 +0000
Message-ID: <278450.rc1441708402@nixpkgs.nixlore.dev>
In-Reply-To: <278450.rc1441595510@nixpkgs.nixlore.dev>
References: <278450@nixpkgs.nixlore.dev> <278450.rc1441595510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278450#discussion_r1441708402
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-critic/package.nix b/pkgs/by-name/go/go-critic/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = go-critic;
> +      command = "gocritic version";
> +    };
> +    updateScript = nix-update-script { };

Why not? Without it, the update script will fail:

```
$ nix-shell ./maintainers/scripts/update.nix --argstr package go-critic
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/katexochen/katexochen/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'

         at /home/katexochen/katexochen/nixpkgs/maintainers/scripts/update.nix:223:3:

          222|   '';
          223|   shellHook = ''
             |   ^
          224|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package with an attribute name `go-critic` does not have a `passthru.updateScript` attribute defined.
```
