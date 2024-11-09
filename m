From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: build fix for tests
Date: Sat, 09 Nov 2024 05:25:52 +0000
Message-ID: <353833.rc1835281227@nixpkgs.nixlore.dev>
In-Reply-To: <353833.rc1834841689@nixpkgs.nixlore.dev>
References: <353833@nixpkgs.nixlore.dev> <353833.rc1834841689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353833#discussion_r1835281227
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

I've committed it for now, and also rebased against master while I was at it.
Feel free to throw in more suggestions or nits, but at this point I feel like this is ready to be merged (it didn't feel like it was quite there before).

Either way, thank you very much for the feedback!
