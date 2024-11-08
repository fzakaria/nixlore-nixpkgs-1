From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: build fix for tests
Date: Fri, 08 Nov 2024 17:54:06 +0000
Message-ID: <353833.rc1834841689@nixpkgs.nixlore.dev>
In-Reply-To: <353833.patch.bdfa0f011297@nixpkgs.nixlore.dev>
References: <353833@nixpkgs.nixlore.dev> <353833.patch.bdfa0f011297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353833#discussion_r1834841689
X-GitHub-Login: Atemu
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

Nit: writeShellApplication would be a lot nicer here.
