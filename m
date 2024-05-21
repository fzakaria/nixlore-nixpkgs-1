From: "jshort" <jshort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to skip/ignore a unit test failure
Date: Tue, 21 May 2024 16:52:24 +0000
Message-ID: <313437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313437
X-GitHub-Login: jshort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm doing a nix build in an odd environment with an old version of nix and various python related unit tests fail which kills my multi-hour build and I'm using 23.11 slightly patched so I assume this is false positive and due to environmental/networking  issues with the build env:

```
python3.11-requests> File "/private/tmp/nix-build-python3.11-requests-2.31.0.drv-0/requests-2.31.0/tests/testserver/server.py", line 15, in consume_socket_content
python3.11-requests> new_content = sock.recv(chunks)
python3.11-requests> ^^^^^^^^^^^^^^^^^
python3.11-requests> ConnectionResetError: [Errno 54] Connection reset by peer
python3.11-requests> warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
python3.11-requests> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.11-requests> =========================== short test summary info ============================
python3.11-requests> FAILED tests/test_lowlevel.py::test_digestauth_401_count_reset_on_redirect - requests.exceptions.ConnectionError: HTTPConnectionPool(host='localhost', p...
python3.11-requests> FAILED tests/test_lowlevel.py::test_fragment_update_on_redirect - requests.exceptions.ConnectionError: ('Connection aborted.', ConnectionRese...
python3.11-requests> ============ 2 failed, 237 passed, 13 skipped, 7 warnings in 17.24s ============
python3.11-requests>/nix/store/iz9asy08kpc61xa6pfg5dj8md1zaqynf-bootstrap-stage3-stdenv-darwin/setup: line 1569: pop_var_context: head of shell_variables not a function context
builder for '/nix/store/pqg8arh7lxisi49n2i26wg18a6x7iyrb-python3.11-requests-2.31.0.drv' failed with exit code 1; last 10 log lines:
    ConnectionResetError: [Errno 54] Connection reset by peer
    
      warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
  
  -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
  =========================== short test summary info ============================
  FAILED tests/test_lowlevel.py::test_digestauth_401_count_reset_on_redirect - requests.exceptions.ConnectionError: HTTPConnectionPool(host='localhost', p...
  FAILED tests/test_lowlevel.py::test_fragment_update_on_redirect - requests.exceptions.ConnectionError: ('Connection aborted.', ConnectionRese...
  ============ 2 failed, 237 passed, 13 skipped, 7 warnings in 17.24s ============
```
Is there a way to not fail a nix build due to unit tests?  Or is my only option to patch away the tests?

I tried `os.environ["NIXPKGS_ALLOW_BROKEN"] = "1"` to no avail.

### Steps to reproduce

```
nix build -f ./nix_repo/nixpkgs-patched-23.11/default.nix -o build_result -j 12 -L eternal-terminal
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313437
