From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: relax flit_core version pin
Date: Fri, 27 Dec 2024 11:47:19 +0000
Message-ID: <367979.c2563617845@nixpkgs.nixlore.dev>
In-Reply-To: <367979@nixpkgs.nixlore.dev>
References: <367979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367979#issuecomment-2563617845
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried in latest nixpkgs on aarch64-darwin,
```nix
    (pkgs.awscli2.overrideAttrs (oldAttrs: {
      postPatch = ''
        substituteInPlace pyproject.toml \
          --replace-fail 'flit_core>=3.7.1,<3.9.1' 'flit_core>=3.7.1' \
          --replace-fail 'awscrt>=0.19.18,<=0.22.0' 'awscrt>=0.22.0' \
          --replace-fail 'cryptography>=40.0.0,<43.0.2' 'cryptography>=43.0.0' \
          --replace-fail 'distro>=1.5.0,<1.9.0' 'distro>=1.5.0' \
          --replace-fail 'docutils>=0.10,<0.20' 'docutils>=0.10' \
          --replace-fail 'prompt-toolkit>=3.0.24,<3.0.39' 'prompt-toolkit>=3.0.24'
        substituteInPlace requirements-base.txt \
          --replace-fail "wheel==0.43.0" "wheel>=0.43.0"
        # Upstream needs pip to build and install dependencies and validates this
        # with a configure script, but we don't as we provide all of the packages
        # through PYTHONPATH
        sed -i '/pip>=/d' requirements/bootstrap.txt
      '';
    }))
```
and
```
 
error: builder for '/nix/store/74ql8cw5hyvahfhzqvcnhnji22hf23jg-awscli2-2.22.13.drv' failed with exit code 1;
       last 25 log lines:
       >         except socket.error as e:
       > >           raise AuthCodeFetcherError(error_msg=e)
       > E           botocore.exceptions.AuthCodeFetcherError: Unable to initialize the OAuth 2.0 authorization callback handler: [Errno 1] Operation not permitted 
       > E            You may use --use-device-code to fall back to the device code flow which does not require the callback handler.
       >
       > awscli/customizations/sso/utils.py:226: AuthCodeFetcherError
       > =============================== warnings summary ===============================
       > tests/unit/customizations/logs/test_startlivetail.py::LiveTailKeyBindingsTest::test_any_key_binding
       >   /nix/store/8zc3wcplydp8gsxms24scpzdca438dk5-python3-3.12.8/lib/python3.12/unittest/mock.py:769: RuntimeWarning: coroutine 'AsyncMockMixin._execute_mock_call' was never awaited
       >     def __setattr__(self, name, value):
       >   Enable tracemalloc to get traceback where the object was allocated.
       >   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
       >
       > tests/unit/customizations/logs/test_startlivetail.py::InteractiveUITest::test_exit
       >   /nix/store/4w9ixw5irrv9y27vqmw6402xqr5a2lq9-python3.12-prompt-toolkit-3.0.48/lib/python3.12/site-packages/prompt_toolkit/key_binding/key_bindings.py:278: RuntimeWarning: coroutine 'AsyncMockMixin._execute_mock_call' was never awaited
       >     keys = tuple(_parse_key(k) for k in keys)
       >   Enable tracemalloc to get traceback where the object was allocated.
       >   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/unit/customizations/sso/test_utils.py::test_get_auth_code_and_state_timeout - botocore.exceptions.AuthCodeFetcherError: Unable to initialize the OAuth 2....
       > ERROR tests/unit/customizations/sso/test_utils.py::TestAuthCodeFetcher::test_expected_auth_code - botocore.exceptions.AuthCodeFetcherError: Unable to initialize the OAuth 2....
       > ERROR tests/unit/customizations/sso/test_utils.py::TestAuthCodeFetcher::test_error - botocore.exceptions.AuthCodeFetcherError: Unable to initialize the OAuth 2....
       > = 1 failed, 4155 passed, 1 skipped, 2 warnings, 2 errors in 122.37s (0:02:02) ==
       For full logs, run 'nix log /nix/store/74ql8cw5hyvahfhzqvcnhnji22hf23jg-awscli2-2.22.13.drv'.
error: 1 dependencies of derivation '/nix/store/7ghv4l9hd0dlx1yqidqaqcik74vlfgly-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i3pm1cspgiv755ymsh9b8rf8by9dbyxy-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/phifafciby24qgdv1jz0c245pdqgl49i-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n2g9j4qxzlp6mhinvfbqi8jf9z0fg0sz-home-manager-generation.drv' failed to build
error: Recipe `home-manager-switch` failed on line 36 with exit code 1
```
