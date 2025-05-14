From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.directv: fix build
Date: Wed, 14 May 2025 02:21:44 +0000
Message-ID: <406827.c2878443587@nixpkgs.nixlore.dev>
In-Reply-To: <406827@nixpkgs.nixlore.dev>
References: <406827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406827#issuecomment-2878443587
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
tests/test_directv.py::test_json_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_directv.py::test_authenticated_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_directv.py::test_text_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_directv.py::test_internal_session - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_directv.py::test_request_port - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_directv.py::test_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_directv.py::test_http_error403 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_directv.py::test_http_error404 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_directv.py::test_http_error500 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_directv.py::test_http_error500_json - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_update - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_remote - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_state_error_mode - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_state_error_tuned - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_state_restricted_mode - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_state_restricted_tuned - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_state_standby - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_status - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_status_access_restricted - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_status_standby - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_status_unavailable - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_tune - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_interface.py::test_tuned - PermissionError: [Errno 1] Operation not permitted
```
later...
```
host = '127.0.0.1', port = 0, family = <AddressFamily.AF_INET: 2>

    def get_port_socket(
        host: str, port: int, family: socket.AddressFamily
    ) -> socket.socket:
        s = socket.socket(family, socket.SOCK_STREAM)
        if REUSE_ADDRESS:
            # Windows has different semantics for SO_REUSEADDR,
            # so don't set it. Ref:
            # https://docs.microsoft.com/en-us/windows/win32/winsock/using-so-reuseaddr-and-so-exclusiveaddruse
            s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
>       s.bind((host, port))
E       PermissionError: [Errno 1] Operation not permitted
```
Maybe add darwinAllowLocalNetworking?
