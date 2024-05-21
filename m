From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.elevenlabs: init at 1.2.2
Date: Tue, 21 May 2024 04:58:35 +0000
Message-ID: <313087.c2121742084@nixpkgs.nixlore.dev>
In-Reply-To: <313087@nixpkgs.nixlore.dev>
References: <313087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313087#issuecomment-2121742084
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest commit and tests upstream tests enabled I'm getting:
```console
            timeout=request_options.get("timeout_in_seconds")
            if request_options is not None and request_options.get("timeout_in_seconds") is not None
            else self._client_wrapper.get_timeout(),
            retries=0,
            max_retries=request_options.get("max_retries") if request_options is not None else 0,  # type: ignore
        ) as _response:
            if 200 <= _response.status_code < 300:
                for _chunk in _response.iter_bytes():
                    yield _chunk
                return
            _response.read()
            if _response.status_code == 422:
                raise UnprocessableEntityError(
                    typing.cast(HttpValidationError, construct_type(type_=HttpValidationError, object_=_response.json()))  # type: ignore
                )
            try:
                _response_json = _response.json()
            except JSONDecodeError:
                raise ApiError(status_code=_response.status_code, body=_response.text)
>           raise ApiError(status_code=_response.status_code, body=_response_json)
E           elevenlabs.core.api_error.ApiError: status_code: 401, body: {'detail': {'status': 'needs_authorization', 'message': 'Neither authorization header >

/nix/store/gaz70dppc499drvzzh554bdvzklfsjig-python3.12-elevenlabs-1.2.2/lib/python3.12/site-packages/elevenlabs/voice_generation/client.py:179: ApiError
=============================== warnings summary ===============================
../../../../nix/store/ggjx693a2vl9sha4q1qqy50m6j0k6mm9-python3.12-pytest-8.1.1/lib/python3.12/site-packages/_pytest/config/__init__.py:1439
  /nix/store/ggjx693a2vl9sha4q1qqy50m6j0k6mm9-python3.12-pytest-8.1.1/lib/python3.12/site-packages/_pytest/config/__init__.py:1439: PytestConfigWarning: Unkno>
  
    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_client.py::test_generate_stream - ValueError: mpv not found, necessary to stream audio. On mac you can instal...
FAILED tests/test_history.py::test_history - elevenlabs.core.api_error.ApiError: status_code: 401, body: {'detail': {'st...
FAILED tests/test_history.py::test_history_item_delete - elevenlabs.core.api_error.ApiError: status_code: 401, body: {'detail': {'st...
FAILED tests/test_model.py::test_model - elevenlabs.core.api_error.ApiError: status_code: 404, body: {'detail': {'st...
FAILED tests/test_voice.py::test_voice_from_id - elevenlabs.core.api_error.ApiError: status_code: 401, body: {'detail': {'st...
FAILED tests/test_voice.py::test_voice_clone - elevenlabs.core.api_error.ApiError: status_code: 401, body: {'detail': {'st...
FAILED tests/test_voice.py::test_voice_design - elevenlabs.core.api_error.ApiError: status_code: 401, body: {'detail': {'st...
============== 7 failed, 4 passed, 1 warning in 65.66s (0:01:05) ===============
/nix/store/g224xn9nwzf16jr94f1jx4jsnlazkl2a-stdenv-darwin/setup: line 1588: pop_var_context: head of shell_variables not a function context
```
running: `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`, weirdly `wip` or `wip --staged` would not pick up my changes, but that's another story.

Thus, they most probably want authentication for this.
