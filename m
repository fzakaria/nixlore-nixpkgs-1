From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.linien-common: fix build by using rpyc4
Date: Wed, 24 Jan 2024 12:31:52 +0000
Message-ID: <283482.c1908035467@nixpkgs.nixlore.dev>
In-Reply-To: <283482@nixpkgs.nixlore.dev>
References: <283482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283482#issuecomment-1908035467
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some deprecation errors for `python3.12`.
```
error: builder for '/nix/store/b240schnqin1rcwhir3z3lq8b8v8y54m-python3.12-rpyc4-4.1.5.drv' failed with exit code 1;
       last 10 log lines:
       >
       > tests/test_threaded_server.py::Test_ThreadPoolServer::test_connection
       >   /build/source/rpyc/utils/server.py:351: DeprecationWarning: setName() is deprecated, set the name attribute instead
       >     self.polling_thread.setName('PollingThread')
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_get_id_pack.py::Test_get_id_pack::test_netref - AttributeError: 'Test_get_id_pack' object has no attribute 'assertEquals'. ...
       > ===== 1 failed, 46 passed, 9 skipped, 12 deselected, 21 warnings in 29.13s =====
       > /nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
```
