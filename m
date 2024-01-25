From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Thu, 25 Jan 2024 17:43:58 +0000
Message-ID: <280826.c1910695985@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1910695985
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not think I can fully test this due to the amount of rebuilds, so please chime in for reviews and find the one mistake I might have done (which I hope I didn't)

Tried to build but it fails on my machine:
```
error: builder for '/nix/store/wc590z8yj6cs043rycgz7sd5id0727kg-python3.11-dulwich-0.21.7.drv' failed with exit code 1;
       last 10 log lines:
       > dulwich/tests/test_repository.py::RepositoryRootTests::test_fetch_ignores_missing_refs
       >   /build/dulwich-0.21.7/dulwich/refs.py:1280: UserWarning: ref refs/heads/blah points at non-present sha 1234566789123456789123567891234657373833
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED dulwich/tests/compat/test_client.py::DulwichTCPClientTest::test_fetch_pack_no_side_band_64k - AssertionError: Lists differ: [b'07a4f52db4e20c8e63d58a342eb7f5a23b2b5d7[85...
       > FAILED dulwich/tests/compat/test_client.py::DulwichTCPClientTest::test_send_pack_nothing_to_send - AssertionError: {b'HEAD': b'514dc6d3fbfe77361bcaef320c4d21[141 chars]be9'} ...
       > ===== 2 failed, 1468 passed, 33 skipped, 1 xfailed, 251 warnings in 5.63s ======
       > /nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/wc590z8yj6cs043rycgz7sd5id0727kg-python3.11-dulwich-0.21.7.drv'.
error: 1 dependencies of derivation '/nix/store/mqwvy609gvix7nhc1f28nlxyx03m48w5-python3.11-breezy-3.3.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q655714kpc1pk5g62r2vggmh5ag67wcj-nix-prefetch-bzr.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9hgcfpwsf3nhi7lasbifjhsrpv9bkam0-nix-prefetch-scripts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5pgl5jvpcvp0kp6d9hss3h57r06ppnd3-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0gxnj3603ybw3qirn233xa1857nmjs2x-nixos-system-jaghut-24.05.20240124.ecc103f.drv' failed to build
```
