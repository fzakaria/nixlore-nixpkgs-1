From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: 2nd fix for pyopenssl
Date: Tue, 03 Jun 2025 07:15:36 +0000
Message-ID: <413332.c2933842947@nixpkgs.nixlore.dev>
In-Reply-To: <413332@nixpkgs.nixlore.dev>
References: <413332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413332#issuecomment-2933842947
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=================================== FAILURES ===================================
_____________________ TestConnection.test_shutdown_closed ______________________

self = <tests.test_ssl.TestConnection object at 0x7fed2e9a4a40>

    def test_shutdown_closed(self):
        """
        If the underlying socket is closed, `Connection.shutdown` propagates
        the write error from the low level write call.
        """
        server, client = loopback()
        server.sock_shutdown(2)
        with pytest.raises(SysCallError) as exc:
>           server.shutdown()

tests/test_ssl.py:2464:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/38pgm5ir3asz3rslh7cvr8ysl7425rlj-python3.12-pyopenssl-24.2.1/lib/python3.12/site-packages/OpenSSL/SSL.py:2426: in shutdown
    self._raise_ssl_error(self._ssl, result)
/nix/store/38pgm5ir3asz3rslh7cvr8ysl7425rlj-python3.12-pyopenssl-24.2.1/lib/python3.12/site-packages/OpenSSL/SSL.py:1907: in _raise_ssl_error
    _raise_current_error()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

exception_type = <class 'OpenSSL.SSL.Error'>

    def exception_from_error_queue(exception_type: Type[Exception]) -> NoReturn:
        """
        Convert an OpenSSL library failure into a Python exception.

        When a call to the native OpenSSL library fails, this is usually signalled
        by the return value, and an error code is stored in an error queue
        associated with the current thread. The err library provides functions to
        obtain these error codes and textual error messages.
        """
        errors = []

        while True:
            error = lib.ERR_get_error()
            if error == 0:
                break
            errors.append(
                (
                    text(lib.ERR_lib_error_string(error)),
                    text(lib.ERR_func_error_string(error)),
                    text(lib.ERR_reason_error_string(error)),
                )
            )

>       raise exception_type(errors)
E       OpenSSL.SSL.Error: [('system library', '', '')]

/nix/store/38pgm5ir3asz3rslh7cvr8ysl7425rlj-python3.12-pyopenssl-24.2.1/lib/python3.12/site-packages/OpenSSL/_util.py:57: Error
______________________ TestConnectionSendall.test_closed _______________________

self = <tests.test_ssl.TestConnectionSendall object at 0x7fed2e9c17c0>

    def test_closed(self):
        """
        If the underlying socket is closed, `Connection.sendall` propagates the
        write error from the low level write call.
        """
        server, client = loopback()
        server.sock_shutdown(2)
        with pytest.raises(SysCallError) as err:
>           server.sendall(b"hello, world")

tests/test_ssl.py:3375:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/38pgm5ir3asz3rslh7cvr8ysl7425rlj-python3.12-pyopenssl-24.2.1/lib/python3.12/site-packages/OpenSSL/SSL.py:2134: in sendall
    self._raise_ssl_error(self._ssl, result)
/nix/store/38pgm5ir3asz3rslh7cvr8ysl7425rlj-python3.12-pyopenssl-24.2.1/lib/python3.12/site-packages/OpenSSL/SSL.py:1907: in _raise_ssl_error
    _raise_current_error()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

exception_type = <class 'OpenSSL.SSL.Error'>

    def exception_from_error_queue(exception_type: Type[Exception]) -> NoReturn:
        """
        Convert an OpenSSL library failure into a Python exception.

        When a call to the native OpenSSL library fails, this is usually signalled
        by the return value, and an error code is stored in an error queue
        associated with the current thread. The err library provides functions to
        obtain these error codes and textual error messages.
        """
        errors = []

        while True:
            error = lib.ERR_get_error()
            if error == 0:
                break
            errors.append(
                (
                    text(lib.ERR_lib_error_string(error)),
                    text(lib.ERR_func_error_string(error)),
                    text(lib.ERR_reason_error_string(error)),
                )
            )

>       raise exception_type(errors)
E       OpenSSL.SSL.Error: [('system library', '', '')]

/nix/store/38pgm5ir3asz3rslh7cvr8ysl7425rlj-python3.12-pyopenssl-24.2.1/lib/python3.12/site-packages/OpenSSL/_util.py:57: Error
=============================== warnings summary ===============================
tests/test_crypto.py:27
tests/test_crypto.py:27
tests/test_crypto.py:27
  /tmp/nix-build-python3.12-pyopenssl-24.2.1.drv-0/source/tests/test_crypto.py:27: DeprecationWarning: CSR support in pyOpenSSL is deprecated. You should use the APIs in cryptography.
    from OpenSSL.crypto import (

tests/test_crypto.py:27
  /tmp/nix-build-python3.12-pyopenssl-24.2.1.drv-0/source/tests/test_crypto.py:27: DeprecationWarning: sign() is deprecated. Use the equivalent APIs in cryptography.
    from OpenSSL.crypto import (

tests/test_crypto.py:27
  /tmp/nix-build-python3.12-pyopenssl-24.2.1.drv-0/source/tests/test_crypto.py:27: DeprecationWarning: verify() is deprecated. Use the equivalent APIs in cryptography.
    from OpenSSL.crypto import (

tests/test_ssl.py::TestContext::test_set_cipher_list[hello world:AES128-SHA1]
  /tmp/nix-build-python3.12-pyopenssl-24.2.1.drv-0/source/tests/test_ssl.py:499: DeprecationWarning: str for cipher_list is no longer accepted, use bytes
    context.set_cipher_list(cipher_string)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========== 2 failed, 499 passed, 9 deselected, 6 warnings in 5.20s ============
```
the test failures are just related to error handling, this means already closed connections / timeouts / cipher errors. Overall we would still improve the situation with this PR. Who cares about broken connections which can get handled properly vs. the tool is broken?

Please backport to 25.05 as well, thank you.
