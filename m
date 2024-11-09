From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: build fix for tests
Date: Sat, 09 Nov 2024 05:11:27 +0000
Message-ID: <353833.rc1835278964@nixpkgs.nixlore.dev>
In-Reply-To: <353833.rc1834841689@nixpkgs.nixlore.dev>
References: <353833@nixpkgs.nixlore.dev> <353833.rc1834841689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353833#discussion_r1835278964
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

> and your shebang patching didn't make sense either now that I look at this closer

Someone noticed ^^"

> You could even add the other two env vars to the wrapper too rather than exporting them in the global script state.

I thought of that, but I'm not sure whether they're needed by the xvfb-run, and I kind of do want to keep the stack order (xvfb-run ⇒ Qt wrapper ⇒ tests) since that's how it works at runtime for real applications too usually.
Also the way it's written the test script can *technically* be used outside the build env, as soon as it has the HOME stuff set that is no longer true (not tragic by any means of course, but somehow my code-senses are tingling when I try to move that bit of code so I'm wary of doing so).
However given that this may include some Xauthority stuff and whatnot I suspect that setting a working *HOME* for xvfb-run is meaningful (though I haven't exactly tested it otherwise).
I do however dislike the exports in the phase since the phases are sourced and not subshelled, which means they could technically affect later phases (not that it matters much, this is just me nit-picking now).

That was a lot of parenthesis.
Anyway, what about this then?

```nix
  checkPhase = ''
    # a Qt wrapper is required to run the Qt backend
    # since the upstream script does not have a way to disable tests individually pytest is used directly instead
    makeQtWrapper "$(command -v pytest)" tests/run.sh \
      --set PYWEBVIEW_LOG debug \
      --add-flags "--deselect tests/test_js_api.py::test_concurrent"

    # HOME and XDG directories are required for the tests
    env \
      HOME=$TMPDIR \
      XDG_RUNTIME_DIR=$TMPDIR/xdg-runtime-dir \
      xvfb-run -s '-screen 0 800x600x24' tests/run.sh
  '';
```

The tests still pass (and I'm inching closer to moving into a forest without computers).

One of the biggest gripes I have with shell scripts is that I can't put comments in continuation lines, which means comments have to move up a little so I condensed them which I guess is fine (just wanted to explain why).
I also wanted to have a `--` line to separate command from vars, but *env* does not like that.
