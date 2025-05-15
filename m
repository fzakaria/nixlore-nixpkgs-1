From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 15:32:41 +0000
Message-ID: <406825.rc2091468109@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091468109
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -58,11 +58,13 @@ jobs:
>              --arg chunkSize 10000
>            # If it uses too much memory, slightly decrease chunkSize
>  
> +          nix-store --export "$(readlink result)" | gzip -n -9 > eval.nar.gz
> +

I remember that to make this work with JSON files, we had to add the `builtins.unsafeDiscardStringContext` in `ci/eval/compare/default.nix`:

```nix
  getAttrs =
    dir:
    let
      raw = builtins.readFile "${dir}/outpaths.json";
      # The file contains Nix paths; we need to ignore them for evaluation purposes,
      # else there will be a "is not allowed to refer to a store path" error.
      data = builtins.unsafeDiscardStringContext raw;
    in
    builtins.fromJSON data;
```

Maybe you hit the same error and worked around it with what you propose here?
