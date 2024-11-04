From: "rtetley" <rtetley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml fails to build on hydra aarch64-darwin
Date: Mon, 04 Nov 2024 12:49:23 +0000
Message-ID: <350394.c2454633497@nixpkgs.nixlore.dev>
In-Reply-To: <350394@nixpkgs.nixlore.dev>
References: <350394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350394#issuecomment-2454633497
X-GitHub-Login: rtetley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm having the same issue in my CI (https://github.com/coq/vscoq/actions/runs/11609185822/job/32325939115)

```zsh
error: builder for '/nix/store/gr2lizjbgmn1snsxbip0v9v5ryn3n34r-ocaml-5.2.0.drv' failed with exit code 2;
       last 10 log lines:
       > File "_none_", line 1:
       > Error: I/O error: dllunixbyt.so_The boot compiler cannot load DLLs: No such file or directory
       > make[3]: *** [Makefile:544: ocamldoc/ocamldoc] Error 2
       > rm ocamldoc/odoc_parser.mli ocamldoc/odoc_text_parser.ml ocamldoc/odoc_lexer.ml ocamldoc/odoc_text_parser.mli ocamldoc/odoc_ocamlhtml.ml ocamldoc/odoc_see_lexer.ml ocamldoc/odoc_text_lexer.ml ocamldoc/odoc_parser.ml
       > make[3]: Leaving directory '/private/tmp/nix-build-ocaml-5.2.0.drv-0/ocaml-5.2.0'
       > make[2]: *** [Makefile:804: all] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-ocaml-5.2.0.drv-0/ocaml-5.2.0'
       > make[1]: *** [Makefile:819: bootstrap] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-ocaml-5.2.0.drv-0/ocaml-5.2.0'
       > make: *** [/nix/store/0rawfy9g1y4c2h4s60sjm6m80cri92n3-Makefile.nixpkgs:15: nixpkgs_world_bootstrap_world_opt] Error 2
       For full logs, run 'nix log /nix/store/gr2lizjbgmn1snsxbip0v9v5ryn3n34r-ocaml-5.2.0.drv'.
```
