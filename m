From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandoc-xnos: patch for Pandoc 3 support
Date: Mon, 24 Feb 2025 10:12:16 +0000
Message-ID: <384725.c2677957653@nixpkgs.nixlore.dev>
In-Reply-To: <384725@nixpkgs.nixlore.dev>
References: <384725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384725#issuecomment-2677957653
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's another issue...
```
pandoc -H ./macros.tex --citeproc --read=markdown --write=latex --standalone --output=TP-R13Y.pdf enonce.md
Traceback (most recent call last):
  File "/nix/store/s191ailk2p7p9ggv47s3fzdf4fhysix1-python3.12-pandoc-xnos-2.5.0/bin/.pandoc-xnos-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/jby74hv6qj246n2kirsa4qi1zp96h4z3-python3.12-pandoc-xnos-2.5.0/lib/python3.12/site-packages/pandocxnos/main.py", line 38, in main
    m.main(stdin, stdout)
  File "/nix/store/85a8n4q273pgjjclsipcgpbp4j48wqvz-pandoc-tablenos-2.3.0/lib/python3.12/site-packages/pandoc_tablenos.py", line 661, in main
    PANDOCVERSION = pandocxnos.init(args.pandocversion, doc)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jby74hv6qj246n2kirsa4qi1zp96h4z3-python3.12-pandoc-xnos-2.5.0/lib/python3.12/site-packages/pandocxnos/core.py", line 224, in init
    _PANDOCVERSION = _get_pandoc_version(pandocversion, doc)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jby74hv6qj246n2kirsa4qi1zp96h4z3-python3.12-pandoc-xnos-2.5.0/lib/python3.12/site-packages/pandocxnos/core.py", line 179, in _get_pandoc_version
    raise RuntimeError(msg)
RuntimeError: Cannot understand pandocversion=3.1.11.1
Error running filter pandoc-xnos:
Filter returned error status 1
error: Recipe `build` failed on line 9 with exit code 83
```
