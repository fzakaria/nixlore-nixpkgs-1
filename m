From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: NixOS/master (with master branch, after #375831 merged)
Date: Wed, 19 Feb 2025 14:05:19 +0000
Message-ID: <383386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383386
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nixpkgs/master after 8706be3

### Steps to reproduce
```
note: keeping build directory '/tmp/nix-build-nixos-manual-html.drv-0/build'
error: builder for '/nix/store/w6rck54hhppladakcz3hl150f97n5c2w-nixos-manual-html.drv' failed with exit code 1;
       last 25 log lines:
       >   File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/__init__.py", line 49, in main
       >     manual.run_cli(args)
       >   File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 729, in run_cli
       >     _run_cli_html(args)
       >   File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 721, in _run_cli_html
       >     md.convert(args.infile, args.outfile)
       >   File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 535, in convert
       >     super().convert(infile, outfile)
       >   File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 42, in convert
       >     raise RuntimeError(f"failed to render manual {infile}") from e
       > RuntimeError: failed to render manual manual.md
       > error:
       >   failed to render manual manual.md
       >
       > caused by:
       >         rendering release-notes/release-notes.md
       >
       > caused by:
       >  rendering release-notes/rl-2505.section.md
       >
       > caused by:
       >        rendering release-notes/../release-notes-nixpkgs/rl-2505.section.md
       >
       > caused by:
       > bad local reference, id #no-broken-symlinks.sh not known
       For full logs, run 'nix log /nix/store/w6rck54hhppladakcz3hl150f97n5c2w-nixos-manual-html.drv'.
error: 1 dependencies of derivation '/nix/store/kzr5c8b8hwfyfsg4rrr0bp1xqbgca6b9-nixos-help.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9jrmmvwxhs7aaq3l4d36qy6k9mv077l3-nixos-help.drv' failed to build
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
❯ nix log /nix/store/w6rck54hhppladakcz3hl150f97n5c2w-nixos-manual-html.drv
Traceback (most recent call last):
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 489, in _included_thing
    inner.append(self.render(included))
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 189, in render
    return super().render(tokens)
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/html.py", line 43, in render
    result = super().render(tokens)
             ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in render
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 129, in _join_block
    return "".join(ls)
           ^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in <lambda>
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                            ^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 144, in do_one
    return self.renderInline(token.children)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 156, in renderInline
    return self._join_inline(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 131, in _join_inline
    return "".join(ls)
           ^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 156, in <lambda>
    return self._join_inline(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                             ^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 153, in do_one
    return self.rules[token.type](tokens[i], tokens, i)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/html.py", line 69, in link_open
    raise UnresolvedXrefError(f"bad local reference, id {href} not known")
nixos_render_docs.html.UnresolvedXrefError: bad local reference, id #no-broken-symlinks.sh not known

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 489, in _included_thing
    inner.append(self.render(included))
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 189, in render
    return super().render(tokens)
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/html.py", line 43, in render
    result = super().render(tokens)
             ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in render
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 129, in _join_block
    return "".join(ls)
           ^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in <lambda>
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                            ^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 146, in do_one
    return self.rules[token.type](tokens[i], tokens, i)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 174, in <lambda>
    'included_sections': lambda *args: self._included_thing("section", *args),
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 491, in _included_thing
    raise RuntimeError(f"rendering {path}") from e
RuntimeError: rendering release-notes/../release-notes-nixpkgs/rl-2505.section.md

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 489, in _included_thing
    inner.append(self.render(included))
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 189, in render
    return super().render(tokens)
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/html.py", line 43, in render
    result = super().render(tokens)
             ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in render
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 129, in _join_block
    return "".join(ls)
           ^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in <lambda>
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                            ^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 146, in do_one
    return self.rules[token.type](tokens[i], tokens, i)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 174, in <lambda>
    'included_sections': lambda *args: self._included_thing("section", *args),
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 491, in _included_thing
    raise RuntimeError(f"rendering {path}") from e
RuntimeError: rendering release-notes/rl-2505.section.md

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 39, in convert
    converted = self._renderer.render(tokens)
Traceback (most recent call last):
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 489, in _included_thing
    inner.append(self.render(included))
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 189, in render
    return super().render(tokens)
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/html.py", line 43, in render
    result = super().render(tokens)
             ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in render
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 129, in _join_block
    return "".join(ls)
           ^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in <lambda>
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                            ^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 144, in do_one
    return self.renderInline(token.children)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 156, in renderInline
    return self._join_inline(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 131, in _join_inline
    return "".join(ls)
           ^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 156, in <lambda>
    return self._join_inline(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                             ^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 153, in do_one
    return self.rules[token.type](tokens[i], tokens, i)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/html.py", line 69, in link_open
    raise UnresolvedXrefError(f"bad local reference, id {href} not known")
nixos_render_docs.html.UnresolvedXrefError: bad local reference, id #no-broken-symlinks.sh not known

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 489, in _included_thing
    inner.append(self.render(included))
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 189, in render
    return super().render(tokens)
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/html.py", line 43, in render
    result = super().render(tokens)
             ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in render
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 129, in _join_block
    return "".join(ls)
           ^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in <lambda>
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                            ^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 146, in do_one
    return self.rules[token.type](tokens[i], tokens, i)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 174, in <lambda>
    'included_sections': lambda *args: self._included_thing("section", *args),
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 491, in _included_thing
    raise RuntimeError(f"rendering {path}") from e
RuntimeError: rendering release-notes/../release-notes-nixpkgs/rl-2505.section.md

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 489, in _included_thing
    inner.append(self.render(included))
                 ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 189, in render
    return super().render(tokens)
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/html.py", line 43, in render
    result = super().render(tokens)
             ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in render
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 129, in _join_block
    return "".join(ls)
           ^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in <lambda>
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                            ^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 146, in do_one
    return self.rules[token.type](tokens[i], tokens, i)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 174, in <lambda>
    'included_sections': lambda *args: self._included_thing("section", *args),
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 491, in _included_thing
    raise RuntimeError(f"rendering {path}") from e
RuntimeError: rendering release-notes/rl-2505.section.md

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 39, in convert
    converted = self._renderer.render(tokens)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 187, in render
    return self._render_book(tokens)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 272, in _render_book
    super(HTMLRenderer, self).render(tokens[6:]),
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in render
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 129, in _join_block
    return "".join(ls)
           ^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 149, in <lambda>
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                            ^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/md.py", line 146, in do_one
    return self.rules[token.type](tokens[i], tokens, i)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 178, in <lambda>
    'included_appendix': lambda *args: self._included_thing("appendix", *args),
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 491, in _included_thing
    raise RuntimeError(f"rendering {path}") from e
RuntimeError: rendering release-notes/release-notes.md

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/__init__.py", line 49, in main
    manual.run_cli(args)
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 729, in run_cli
    _run_cli_html(args)
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 721, in _run_cli_html
    md.convert(args.infile, args.outfile)
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 535, in convert
    super().convert(infile, outfile)
  File "/nix/store/3y5y2phs4qjp4z10kq1ibz0g9gsw5f5h-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 42, in convert
    raise RuntimeError(f"failed to render manual {infile}") from e
RuntimeError: failed to render manual manual.md
error:
        failed to render manual manual.md

caused by:
        rendering release-notes/release-notes.md

caused by:
        rendering release-notes/rl-2505.section.md

caused by:
        rendering release-notes/../release-notes-nixpkgs/rl-2505.section.md

caused by:
bad local reference, id #no-broken-symlinks.sh not known
```
### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.14, NixOS, 25.05 (Warbler), 25.05.20250219.255804f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/md7nalh1hay96kvy37lj17szvf91jafl-source`

### Notify maintainers

@Mic92
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383386
