From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 21:31:47 +0000
Message-ID: <406740.rc2124965382@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124965382
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/schema.nix b/pkgs/development/cuda-modules/_cuda/db/schema.nix
> @@ -0,0 +1,608 @@
> [...]
> +        else
> +          throw "The option `${lib.showOption loc}' has conflicting definition values of same length:${
> +            lib.showDefs [
> +              a
> +              b
> +            ]
> +          }"
> +      ) (lib.head defs) (lib.tail defs)).value;

```suggestion
    mergeByLength =
    getLength: loc: defs:
    if defs == [ ] then
      abort "This case should never happen."
    else
      (lib.foldl' (
        a: b:
        let
          aLen = getLength a.value;
          bLen = getLength b.value;
        in
        if a.value == b.value || aLen > bLen then
          a
        else if bLen > aLen then
          b
        else
          throw "The option `${lib.showOption loc}' has conflicting definition values of same length:${
            lib.showDefs [
              a
              b
            ]
          }"
      ) (lib.head defs) (lib.tail defs)).value;
```
