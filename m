From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Sat, 18 Jan 2025 10:45:02 +0000
Message-ID: <373563.rc1921039965@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1919819182@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1919819182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1921039965
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -1,52 +1,59 @@
> [...]
> -    # safe-pysha3 requires Python 3.9+ while pycryptodome does not.
> -    # https://github.com/ethereum/eth-hash/issues/46#issuecomment-1314029211
> -    ++ lib.optional (pythonAtLeast "3.9") optional-dependencies.pysha3;
> +    # safe-pysha3 is not available on pypy
> +    ++ lib.optional (!isPyPy) optional-dependencies.pysha3;
>  
> +  # Backends need to be tested separatly and can not use hook
>    checkPhase =

Though, it failed:
```
error: builder for '/nix/store/gl0csdcd15nzzwq0zq3yvh1hx73q9bml-python3.13-eth-hash-0.7.1.drv' failed with exit code 1;
       last 25 log lines:
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[auto-parts2-\xc5\xd2F\x01\x86\xf7#<\x92~}\xb2\xdc\xc7\x03\xc0\xe5\x00\xb6S\xca\x82';{\xfa\xd8\x04]\x85\xa4p]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[explicit-parts0-\xc5\xd2F\x01\x86\xf7#<\x92~}\xb2\xdc\xc7\x03\xc0\xe5\x00\xb6S\xca\x82';{\xfa\xd8\x04]\x85\xa4p]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[auto-parts5-\xb1\xf3T\xb2\x8f\xf2\x84R\xd6\xb9\xd6\x1fA\x06\x1b\xbe\x82\xbe\xb1\xfc\x98\xf33d\xa8\x05\x8d\x1a]\x16M\x05]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[explicit-parts2-\xc5\xd2F\x01\x86\xf7#<\x92~}\xb2\xdc\xc7\x03\xc0\xe5\x00\xb6S\xca\x82';{\xfa\xd8\x04]\x85\xa4p]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[explicit-parts4-\xb1\xf3T\xb2\x8f\xf2\x84R\xd6\xb9\xd6\x1fA\x06\x1b\xbe\x82\xbe\xb1\xfc\x98\xf33d\xa8\x05\x8d\x1a]\x16M\x05]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[explicit-parts3-\xc5\xd2F\x01\x86\xf7#<\x92~}\xb2\xdc\xc7\x03\xc0\xe5\x00\xb6S\xca\x82';{\xfa\xd8\x04]\x85\xa4p]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[explicit-parts7-\xb1\xf3T\xb2\x8f\xf2\x84R\xd6\xb9\xd6\x1fA\x06\x1b\xbe\x82\xbe\xb1\xfc\x98\xf33d\xa8\x05\x8d\x1a]\x16M\x05]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[explicit-parts5-\xb1\xf3T\xb2\x8f\xf2\x84R\xd6\xb9\xd6\x1fA\x06\x1b\xbe\x82\xbe\xb1\xfc\x98\xf33d\xa8\x05\x8d\x1a]\x16M\x05]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[env-parts3-\xc5\xd2F\x01\x86\xf7#<\x92~}\xb2\xdc\xc7\x03\xc0\xe5\x00\xb6S\xca\x82';{\xfa\xd8\x04]\x85\xa4p]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[explicit-parts6-\xb1\xf3T\xb2\x8f\xf2\x84R\xd6\xb9\xd6\x1fA\x06\x1b\xbe\x82\xbe\xb1\xfc\x98\xf33d\xa8\x05\x8d\x1a]\x16M\x05]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[env-parts2-\xc5\xd2F\x01\x86\xf7#<\x92~}\xb2\xdc\xc7\x03\xc0\xe5\x00\xb6S\xca\x82';{\xfa\xd8\x04]\x85\xa4p]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[env-parts1-\xc5\xd2F\x01\x86\xf7#<\x92~}\xb2\xdc\xc7\x03\xc0\xe5\x00\xb6S\xca\x82';{\xfa\xd8\x04]\x85\xa4p]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[env-parts0-\xc5\xd2F\x01\x86\xf7#<\x92~}\xb2\xdc\xc7\x03\xc0\xe5\x00\xb6S\xca\x82';{\xfa\xd8\x04]\x85\xa4p]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[env-parts6-\xb1\xf3T\xb2\x8f\xf2\x84R\xd6\xb9\xd6\x1fA\x06\x1b\xbe\x82\xbe\xb1\xfc\x98\xf33d\xa8\x05\x8d\x1a]\x16M\x05]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[env-parts7-\xb1\xf3T\xb2\x8f\xf2\x84R\xd6\xb9\xd6\x1fA\x06\x1b\xbe\x82\xbe\xb1\xfc\x98\xf33d\xa8\x05\x8d\x1a]\x16M\x05]
       > ERROR tests/backends/pysha3/test_results.py::test_copy_keccak_256_preimage[explicit]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[env-parts4-\xb1\xf3T\xb2\x8f\xf2\x84R\xd6\xb9\xd6\x1fA\x06\x1b\xbe\x82\xbe\xb1\xfc\x98\xf33d\xa8\x05\x8d\x1a]\x16M\x05]
       > ERROR tests/backends/pysha3/test_results.py::test_update_digest_update[explicit]
       > ERROR tests/backends/pysha3/test_results.py::test_keccak_256_preimage[env-parts5-\xb1\xf3T\xb2\x8f\xf2\x84R\xd6\xb9\xd6\x1fA\x06\x1b\xbe\x82\xbe\xb1\xfc\x98\xf33d\xa8\x05\x8d\x1a]\x16M\x05]
       > ERROR tests/backends/pysha3/test_results.py::test_copy_keccak_256_preimage[env]
       > ERROR tests/backends/pysha3/test_results.py::test_update_digest_update[auto]
       > ERROR tests/backends/pysha3/test_results.py::test_copy_keccak_256_preimage[auto]
       > ERROR tests/backends/pysha3/test_results.py::test_update_digest_update[env]
       > ERROR tests/backends/pysha3/test_results.py::test_auto_pickleable
       > ======================== 43 passed, 37 errors in 1.10s =========================
       For full logs, run 'nix log /nix/store/gl0csdcd15nzzwq0zq3yvh1hx73q9bml-python3.13-eth-hash-0.7.1.drv'.
```
