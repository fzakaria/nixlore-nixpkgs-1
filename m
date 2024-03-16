From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dnspython: 2.4.2 -> 2.6.1
Date: Sat, 16 Mar 2024 12:28:57 +0000
Message-ID: <289916.c2001972844@nixpkgs.nixlore.dev>
In-Reply-To: <289916@nixpkgs.nixlore.dev>
References: <289916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289916#issuecomment-2001972844
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin sometimes tests fail:
```
error: builder for '/nix/store/2iazia8lv0bg81ddj47778h3h0javxc3-python3.11-dnspython-2.6.1.drv' failed with exit code 1;
       last 10 log lines:
       >
       > tests/test_resolver_override.py:104: AssertionError
       > ----------------------------- Captured stdout call -----------------------------
       > NOT EQUIVALENT
       > [(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8844', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8888', 53, 0, 0))]
       > [(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.4.4', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.8.8', 53, 0, 0))]
       > =========================== short test summary info ============================
       > FAILED tests/test_resolver_override.py::OverrideSystemResolverTestCase::test_basic_getaddrinfo - AssertionError: False is not true
       > =========== 1 failed, 1292 passed, 51 skipped, 1 deselected in 6.76s ===========
       > /nix/store/2bk7pdfil8yvh6c8rsbrngbb7qg18hkl-stdenv-darwin/setup: line 1587: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/2iazia8lv0bg81ddj47778h3h0javxc3-python3.11-dnspython-2.6.1.drv'.
```
