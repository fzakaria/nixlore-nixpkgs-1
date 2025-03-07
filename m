From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 07 Mar 2025 10:30:52 +0000
Message-ID: <370444.rc1984829967@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1984829967
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +                if file.secret then "secret" else "public"
> +              }/${input}/${file.name} "$in"/${input}/${file.name}
> +            '') (lib.attrValues config.vars.generators.${input}.files)}
> +          '') gen.dependencies}
> +
> +          # outputs
> +          out=$(mktemp -d)
> +          trap 'rm -rf $out' EXIT

Traps override each other. Confer `(trap 'echo a' EXIT; trap 'echo b' EXIT)`.

The way it stands, unless the script exits prematurely, only the very final `'rm -rf $out'` gets executed, leaving all the other `$out`s, and all `$in`s and `$prompts`s unremoved. This issue becomes apparent when declaring variables readonly.

One possible solution would be to spawn a subshell for each generator, e.g.:
```
...
elif [ $all_files_missing = true ] ; then
  (
    prompts=$(mktemp -d)
    in=$(mktemp -d)
    out=$(mktemp -d)
    readonly prompts in out # optional assertion
    trap 'rm -fR "$prompts" "$in" "$out"' EXIT
    export prompts in out
    ...
  )
fi
```
