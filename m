From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Sun, 24 Nov 2024 17:50:41 +0000
Message-ID: <352629.rc1855502275@nixpkgs.nixlore.dev>
In-Reply-To: <352629.patch.d6e71a318d16@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev> <352629.patch.d6e71a318d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#discussion_r1855502275
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -183,6 +183,26 @@ let
>           || isWasm                                                     # WASM
>          ) && !isStatic;
>  
> +      # Controls whether libunwind is enabled.
> +      hasStackUnwinding = !(final.isWasm || final.isFreeBSD || final.isDarwin || final.isNone);
> +
> +      # You often don't want excepetions in an embedded setting, disable them by default.
> +      hasExceptions = !(final.isNone || final.isWasm);

```suggestion
      # You often don't want exceptions in an embedded setting, disable them by default.
      hasExceptions = !(final.isNone || final.isWasm);
```
