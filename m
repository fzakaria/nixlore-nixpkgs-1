From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 20:17:42 +0000
Message-ID: <353131.rc1826768481@nixpkgs.nixlore.dev>
In-Reply-To: <353131.patch.33bb62488717@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev> <353131.patch.33bb62488717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#discussion_r1826768481
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -549,6 +533,27 @@ assert attrs ? outputHash -> (
> [...]
> +    if builtins.elem "all" hardeningDisable'
> +    then []
> +    else subtractLists hardeningDisable' (defaultHardeningFlags ++ hardeningEnable);
> +
> +  # hardeningDisable additionally supports "all".
> +  erroneousHardeningFlags = subtractLists knownHardeningFlags (hardeningEnable ++ remove "all" hardeningDisable);
> +
> +  env = (attrs.env or {}) // lib.optionalAttrs __structuredAttrs {

running nixpkgs-review 

```
        at /home/kirillvr/.cache/nixpkgs-review/pr-353131/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:554:27:
          553|
          554|   env = (attrs.env or {}) // lib.optionalAttrs __structuredAttrs {
             |                           ^
          555|     NIX_HARDENING_ENABLE = builtins.concatStringsSep " " enabledHardeningOptions;

       error: expected a set but found a string with context: "/nix/store/7awmks5w8v9yjgqbpmv3qa79k2qqg52i-wee-slack-env/lib/python3.12/site-packages"
```
