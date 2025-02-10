From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolmen_lsp: init at 0.10
Date: Mon, 10 Feb 2025 15:03:51 +0000
Message-ID: <380805.rc1949272126@nixpkgs.nixlore.dev>
In-Reply-To: <380805.rc1948521931@nixpkgs.nixlore.dev>
References: <380805@nixpkgs.nixlore.dev> <380805.rc1948521931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380805#discussion_r1949272126
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dolmen/lsp.nix b/pkgs/development/ocaml-modules/dolmen/lsp.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildDunePackage,
> +  dolmen,
> +  dolmen_loop,
> +  dolmen_type,
> +  linol,
> +  linol-lwt,
> +  logs,
> +# lsp, # transitive dependency from linol

`dolmen_lsp` depends on `lsp` - if I add that to `buildInputs`, the build will fail: 

```console
$ nix log /nix/store/lm71r4bs3ik1fmsjm5l92jjixr58lzi6-ocaml5.2.1-dolmen_lsp-0.10.drv
Conflicting ocaml packages detected
findlib: [WARNING] Package lsp has multiple definitions in /nix/store/8k6gqgfc6mazgzwbg9fcabi8408rc70b-ocaml5.2.1-lsp-1.18.0/lib/ocaml/5.2.1/site-lib/lsp/META, /nix/store/c0vpf0yanwbk4zbn5ynn4mamdf583ikk-ocaml5>
Set dontDetectOcamlConflicts to true to disable this check.
```

Since `lsp` is brought in transitively from `linol`, I feel like adding a comment on where `lsp` is from is better than setting `dontDetectOcamlConflicts` and throw in the duplicate dependency in `buildInputs`
