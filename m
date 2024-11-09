From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: build fix for tests
Date: Sat, 09 Nov 2024 04:44:20 +0000
Message-ID: <353833.rc1835275070@nixpkgs.nixlore.dev>
In-Reply-To: <353833.rc1834841689@nixpkgs.nixlore.dev>
References: <353833@nixpkgs.nixlore.dev> <353833.rc1834841689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353833#discussion_r1835275070
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
> @@ -55,16 +55,16 @@ buildPythonPackage rec {
> [...]
> -    substituteInPlace run.sh \
> -      --replace "PYTHONPATH=.." "PYTHONPATH=$PYTHONPATH" \
> -      --replace "pywebviewtest test_js_api.py::test_concurrent ''${PYTEST_OPTIONS}" "# skip flaky test_js_api.py::test_concurrent"
> +    cat > tests/run.sh <<"END"
> +    #!/usr/bin/env bash
> +    export PYWEBVIEW_LOG=debug
> +    python3 -m pytest --deselect tests/test_js_api.py::test_concurrent
> +    END

@Atemu Hmmm.… I agree. The problem with that is that the file currently doesn't have an existing let binding where I could put that, which'd mean a huge and annoying to undo diff, or some hard to read Nix interpolation inlining (which.… isn't that much worse than a here-doc I guess), and after everything's said and done it'd *still* have to get passed through the Qt wrapper which'd then have to be changed to the one that isn't inplace.

Like, if it wasn't for the Qt wrapper I would've already changed this to something like `env PYWEBVIEW_LOG=debug python3 ...` and inlined the whole thing without a here-doc, but somehow every solution just feels equally awkward in a different way.

[insert me reading up on the entire makeWrapper infra here]

Okay, how about this?

```nix
  checkPhase = ''
    # Cannot create directory /homeless-shelter/.... Error: FILE_ERROR_ACCESS_DENIED
    export HOME=$TMPDIR
    # QStandardPaths: XDG_RUNTIME_DIR not set
    export XDG_RUNTIME_DIR=$HOME/xdg-runtime-dir

    # a Qt wrapper is required to run the Qt backend
    # since the upstream script does not have a way to disable tests individually pytest is used directly instead
    makeQtWrapper "$(command -v pytest)" tests/run.sh \
      --set PYWEBVIEW_LOG debug \
      --add-flags "--deselect tests/test_js_api.py::test_concurrent"

    xvfb-run -s '-screen 0 800x600x24' tests/run.sh
  '';
```

It is equally awkward but it does handle all of the things in one place.
I made use of the `command -v` idiom to get the path at runtime, this avoids edge-cases when overriding since nothing is interpolated into the script so *PATH* changes during build time still work as expected (and the wrapper infra requires a file rather than a command).

Still not happy with it, but it seems to be the least cursed IMHO.
Would that solve your nit without creating more nits?
If so I'll put it in the PR.
