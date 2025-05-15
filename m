From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioopenssl: disable failing network tests
Date: Thu, 15 May 2025 16:53:43 +0000
Message-ID: <406044.rc2091613664@nixpkgs.nixlore.dev>
In-Reply-To: <406044.rc2091561587@nixpkgs.nixlore.dev>
References: <406044@nixpkgs.nixlore.dev> <406044.rc2091561587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406044#discussion_r2091613664
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioopenssl/default.nix b/pkgs/development/python-modules/aioopenssl/default.nix
> @@ -19,12 +26,36 @@ buildPythonPackage rec {
> [...]
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  disabledTests = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
> +    # address already in use
> +    "test_renegotiate"
> +
> +    # network access (fails in sandbox)

You would think so, but that fails in the sandbox. It's enough to make `sandbox=false` work as long as I disable one test. 

Here it is with `sandbox=true` (which is why I've disabled the tests):
```sh
       > FAILED tests/test_e2e.py::TestSSLConnection::test_abort - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_close_during_handshake - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_data_is_sent_after_handshake - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_local_addr - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_no_data_is_received_after_handshake - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_no_data_is_received_if_handshake_crashes - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_no_data_is_sent_if_handshake_crashes - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_post_handshake_exception_is_propagated - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_recv_large_data - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_renegotiation - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_send_and_receive_data - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_send_large_data - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_send_recv_large_data - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnection::test_starttls - PermissionError: [Errno 1] error while attempting to bind on address ('127....
       > FAILED tests/test_e2e.py::TestSSLConnectionThreadServer::test_connect_send_recv_close - PermissionError: [Errno 1] Operation not permitted
       > FAILED tests/test_e2e.py::TestSSLConnectionThreadServer::test_renegotiate - PermissionError: [Errno 1] Operation not permitted
```
