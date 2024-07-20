From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sat, 20 Jul 2024 23:30:01 +0000
Message-ID: <327114.rc1685551194@nixpkgs.nixlore.dev>
In-Reply-To: <327114.rc1685533929@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.rc1685533929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1685551194
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1798,6 +1799,51 @@ rec {
> [...]
> +    ```nix
> +    getFirstOutput [ "include" "dev" ] pkgs.openssl
> +    => "/nix/store/00000000000000000000000000000000-openssl-1.0.1r-dev"
> +    ```
> +
> +    :::
> +  */
> +  getFirstOutput =

Here's where we are right now. Derivations that do not

```
nix-repl> pkgs' = lib.filterAttrs (name: value: (builtins.tryEval (lib.isDerivation value && value ? outputs && !(builtins.elem "out" (value.outputs or [])))).value) pkgs
nix-repl> builtins.attrNames pkgs'                                                                                                                                         
[ "sagetex" ]
nix-repl> sagetex.outputs
[ "tex" ]
```

The choice also affects packages that list other outputs before `out`, e.g., with the current implementation:

```
nix-repl> (lib.getFirstOutput [ "lib" "out" ] sqlite).outputName     
"out"
nix-repl> (lib.getFirstOutput [ "lib" ] sqlite).outputName        
"bin"
```
