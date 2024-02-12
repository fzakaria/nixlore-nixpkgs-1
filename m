From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: black (python) is broken due to missing grammars
Date: Mon, 12 Feb 2024 20:27:43 +0000
Message-ID: <288380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288380
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As of latest nixos-unstable, black fails with python 3.10/3.11/3.12.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p --pure "python311.withPackages(ps: with ps; [ black ])"`
2. `echo "print('Hello world')" > foo.py`
3. `black ./foo.py`
```
Traceback (most recent call last):
  File "/nix/store/4igrm8wlz78c02q0v2p51vhl55nh0vd3-python3.11-black-23.11.0/bin/.black-wrapped", line 6, in <module>
    from black import patched_main
  File "/nix/store/yn8vm7djjzv4cn7f2hjaly6ywm56g903-python3-3.11.7-env/lib/python3.11/site-packages/black/__init__.py", line 39, in <module>
    from black.comments import normalize_fmt_off
  File "/nix/store/yn8vm7djjzv4cn7f2hjaly6ywm56g903-python3-3.11.7-env/lib/python3.11/site-packages/black/comments.py", line 7, in <module>
    from black.nodes import (
  File "/nix/store/yn8vm7djjzv4cn7f2hjaly6ywm56g903-python3-3.11.7-env/lib/python3.11/site-packages/black/nodes.py", line 22, in <module>
    pygram.initialize(CACHE_DIR)
  File "/nix/store/yn8vm7djjzv4cn7f2hjaly6ywm56g903-python3-3.11.7-env/lib/python3.11/site-packages/blib2to3/pygram.py", line 175, in initialize
    python_grammar = driver.load_packaged_grammar("blib2to3", _GRAMMAR_FILE, cache_dir)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yn8vm7djjzv4cn7f2hjaly6ywm56g903-python3-3.11.7-env/lib/python3.11/site-packages/blib2to3/pgen2/driver.py", line 291, in load_packaged_grammar
    return load_grammar(grammar_source, gp=gp)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yn8vm7djjzv4cn7f2hjaly6ywm56g903-python3-3.11.7-env/lib/python3.11/site-packages/blib2to3/pgen2/driver.py", line 263, in load_grammar
    g.load(gp)
  File "/nix/store/yn8vm7djjzv4cn7f2hjaly6ywm56g903-python3-3.11.7-env/lib/python3.11/site-packages/blib2to3/pgen2/grammar.py", line 124, in load
    d = pickle.load(f)
        ^^^^^^^^^^^^^^
EOFError: Ran out of input
```
Expected behavior: no error

### Notify maintainers

@autophagy
@sveitser

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 24.05 (Uakari), 24.05.20240210.d934204`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288380
