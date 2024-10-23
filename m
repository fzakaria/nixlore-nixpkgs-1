From: "lgbishop" <lgbishop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pychess: init at 1.0.5
Date: Wed, 23 Oct 2024 16:44:10 +0000
Message-ID: <344387.rc1813171020@nixpkgs.nixlore.dev>
In-Reply-To: <344387.rc1812225969@nixpkgs.nixlore.dev>
References: <344387@nixpkgs.nixlore.dev> <344387.rc1812225969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344387#discussion_r1813171020
X-GitHub-Login: lgbishop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pychess/package.nix b/pkgs/by-name/py/pychess/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    export HOME=$(mktemp -d)
> +    export PYTHONPATH=./lib:$PYTHONPATH
> +    ${python3Packages.python.interpreter} pgn2ecodb.py
> +    ${python3Packages.python.interpreter} create_theme_preview.py
> +  '';
> +
> +  postInstall = ''
> +    cp -r $out/share/pychess/* $out/lib/python*/

I do believe so. Without the assets copied across, the app fails to execute and throws the following:
```
Warning: eco.db not found, please run pgn2ecodb.sh
Traceback (most recent call last):
  File "/nix/store/q3hqdlh51r5jp9fqzjg59k0l1i4wj1q3-pychess-1.0.5/bin/.pychess-wrapped", line 237, in <module>
    from pychess.Main import PyChess
  File "/nix/store/q3hqdlh51r5jp9fqzjg59k0l1i4wj1q3-pychess-1.0.5/lib/python3.12/site-packages/pychess/Main.py", line 22, in <module>
    from pychess.widgets import enginesDialog, newGameDialog
  File "/nix/store/q3hqdlh51r5jp9fqzjg59k0l1i4wj1q3-pychess-1.0.5/lib/python3.12/site-packages/pychess/widgets/enginesDialog.py", line 14, in <module>
    from pychess.widgets import newGameDialog
  File "/nix/store/q3hqdlh51r5jp9fqzjg59k0l1i4wj1q3-pychess-1.0.5/lib/python3.12/site-packages/pychess/widgets/newGameDialog.py", line 70, in <module>
    from pychess.widgets.BoardControl import BoardControl
  File "/nix/store/q3hqdlh51r5jp9fqzjg59k0l1i4wj1q3-pychess-1.0.5/lib/python3.12/site-packages/pychess/widgets/BoardControl.py", line 41, in <module>
    from . import preferencesDialog
  File "/nix/store/q3hqdlh51r5jp9fqzjg59k0l1i4wj1q3-pychess-1.0.5/lib/python3.12/site-packages/pychess/widgets/preferencesDialog.py", line 34, in <module>
    from pychess.gfx import Pieces
  File "/nix/store/q3hqdlh51r5jp9fqzjg59k0l1i4wj1q3-pychess-1.0.5/lib/python3.12/site-packages/pychess/gfx/Pieces.py", line 128, in <module>
    makruk_svg_pieces = get_svg_pieces("makruk")
                        ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/q3hqdlh51r5jp9fqzjg59k0l1i4wj1q3-pychess-1.0.5/lib/python3.12/site-packages/pychess/gfx/Pieces.py", line 116, in get_svg_pieces
    rsvg_handles[c][p] = Rsvg.Handle.new_from_file(
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^
gi.repository.GLib.GError: rsvg-error-quark: I/O error: Error opening file /nix/store/q3hqdlh51r5jp9fqzjg59k0l1i4wj1q3-pychess-1.0.5/lib/python3.12/pieces/makruk/wp.svg: No such file or directory (0)
```
(In addition to the seemingly benign `ERROR: gst_player requires pygobject to be installed.`)
