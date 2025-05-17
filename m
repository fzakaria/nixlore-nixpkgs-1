From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: remove `nix search` warning spam
Date: Sat, 17 May 2025 12:51:21 +0000
Message-ID: <407904.rc2094115159@nixpkgs.nixlore.dev>
In-Reply-To: <407904.patch.a249cd2ea279@nixpkgs.nixlore.dev>
References: <407904@nixpkgs.nixlore.dev> <407904.patch.a249cd2ea279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407904#discussion_r2094115159
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
> @@ -163,7 +154,8 @@ stubs
>    ### S ###
>  
>    stdenvNoCF =
> -    lib.warn "darwin.stdenvNoCF: use `stdenv` or `stdenvNoCC`; this will be removed in 25.11"
> +    lib.warnOnInstantiate
> +      "darwin.stdenvNoCF: use `stdenv` or `stdenvNoCC`; this will be removed in 25.11"

Correctly warns the first time `darwin.stdenvNoCF.mkDerivation` is used:

```
nix-repl> :b darwin.stdenvNoCF.mkDerivation { name = "test"; }
evaluation warning: darwin.stdenvNoCF: use `stdenv` or `stdenvNoCC`; this will be removed in 25.11
error: builder for '/nix/store/wn6zg4zh9as201sryrf4v15v3hra8j1v-test.drv' failed with exit code 1;
       last 2 log lines:
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run:
         nix log /nix/store/wn6zg4zh9as201sryrf4v15v3hra8j1v-test.drv
[0 built (1 failed)]
```
