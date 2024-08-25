From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 25 Aug 2024 16:03:50 +0000
Message-ID: <294504.c2308907202@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2308907202
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 435f51c37faf74375134dfbd7c5a4560da2a9ea7 `postgresql: split dev output` broke NixOS manual build in `staging` as:

```
$ nix build -f nixos config.system.build.manual.manualHTML -L

nixos-manual-html> Traceback (most recent call last):
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 128, in _parse_included_blocks
nixos-manual-html>     tokens = self._parse(f.read(), auto_id_prefix=prefix)
nixos-manual-html>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 526, in _parse
nixos-manual-html>     tokens = super()._parse(src,auto_id_prefix=auto_id_prefix)
nixos-manual-html>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 80, in _parse
nixos-manual-html>     check_structure(self._current_type[-1], tokens)
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual_structure.py", line 84, in check_structure
nixos-manual-html>     raise RuntimeError(f"heading in line {token.map[0] + 1} does not have an id")
nixos-manual-html> RuntimeError: heading in line 366 does not have an id
nixos-manual-html> The above exception was the direct cause of the following exception:
nixos-manual-html> Traceback (most recent call last):
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 128, in _parse_included_blocks
nixos-manual-html>     tokens = self._parse(f.read(), auto_id_prefix=prefix)
nixos-manual-html>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 526, in _parse
nixos-manual-html>     tokens = super()._parse(src,auto_id_prefix=auto_id_prefix)
nixos-manual-html>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 100, in _parse
nixos-manual-html>     self._parse_included_blocks(token, args)
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 132, in _parse_included_blocks
nixos-manual-html>     raise RuntimeError(f"processing included file {path} from line {lnum}") from e
nixos-manual-html> RuntimeError: processing included file /nix/store/48631l3hj5l06lygdbjiccwsqq47zmwh-postgresql.md from line 83
nixos-manual-html> The above exception was the direct cause of the following exception:
nixos-manual-html> Traceback (most recent call last):
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 36, in convert
nixos-manual-html>     tokens = self._parse(infile.read_text())
nixos-manual-html>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 526, in _parse
nixos-manual-html>     tokens = super()._parse(src,auto_id_prefix=auto_id_prefix)
nixos-manual-html>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 100, in _parse
nixos-manual-html>     self._parse_included_blocks(token, args)
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 132, in _parse_included_blocks
nixos-manual-html>     raise RuntimeError(f"processing included file {path} from line {lnum}") from e
nixos-manual-html> RuntimeError: processing included file configuration/configuration.md from line 41
nixos-manual-html> The above exception was the direct cause of the following exception:
nixos-manual-html> Traceback (most recent call last):
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/__init__.py", line 49, in main
nixos-manual-html>     manual.run_cli(args)
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 704, in run_cli
nixos-manual-html>     _run_cli_html(args)
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 696, in _run_cli_html
nixos-manual-html>     md.convert(args.infile, args.outfile)
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 523, in convert
nixos-manual-html>     super().convert(infile, outfile)
nixos-manual-html>   File "/nix/store/4yyh0fh7h6yhwcgsppdffxfz9q2ismnx-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 41, in convert
nixos-manual-html>     raise RuntimeError(f"failed to render manual {infile}") from e
nixos-manual-html> RuntimeError: failed to render manual manual.md
nixos-manual-html> error:
nixos-manual-html>      failed to render manual manual.md
nixos-manual-html> caused by:
nixos-manual-html>      processing included file configuration/configuration.md from line 41
nixos-manual-html> caused by:
nixos-manual-html>      processing included file /nix/store/48631l3hj5l06lygdbjiccwsqq47zmwh-postgresql.md from line 83
nixos-manual-html> caused by:
nixos-manual-html>      heading in line 366 does not have an id
```
