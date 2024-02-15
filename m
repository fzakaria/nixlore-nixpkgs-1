From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 0.9.2 -> 0.10.0, python3Packages.sqlglot:20.9.0 -> 21.1, duckdb-engine: 0.9.2 -> 0.11.1
Date: Thu, 15 Feb 2024 23:38:02 +0000
Message-ID: <288913.c1947513507@nixpkgs.nixlore.dev>
In-Reply-To: <288913@nixpkgs.nixlore.dev>
References: <288913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288913#issuecomment-1947513507
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[edit] this is now fixed by disabling the racy test `test_query_interruption`

so aarch64-darwin unit tests ran and passed but the duckdb python unit-tests have a failure rate of 50%. [fail 1](https://logs.ofborg.org/?key=nixos/nixpkgs.288913&attempt_id=ccabe88f-440b-42c3-b896-645454eb2173) [fail 2](https://logs.ofborg.org/?attempt_id=8f7190f3-c49d-48d1-ab45-811448ac38a3&key=nixos%2Fnixpkgs.288913) due to getting a `KeyboardInterrupt`. these tests have [pass 1](https://logs.ofborg.org/?attempt_id=a4d829de-6b68-4ad8-8b2c-c367616fb348&key=nixos%2Fnixpkgs.288913) [pass 2](https://logs.ofborg.org/?attempt_id=9e1b41e9-e083-4b13-a4e5-3ef16847c8f0&key=nixos%2Fnixpkgs.288913) before. looking back on the [hydra builds](https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.duckdb.aarch64-darwin/all) the previous releases are green.
```console
tests/fast/api/test_read_csv.py::TestReadCSV::test_dtype_as_list
  /nix/store/14a99rbrb350d4zp49ds09isyssm5ksm-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:262: PluggyTeardownRaisedWarning: A plugin raised an exception during an old-style hookwrapper teardown.
  Plugin: capturemanager, Hook: pytest_runtest_setup
  KeyboardInterrupt: 
  For more information see https://pluggy.readthedocs.io/en/stable/api_reference.html#pluggy.PluggyTeardownRaisedWarning
    lambda: ihook(item=item, **kwds), when=when, reraise=reraise
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! KeyboardInterrupt !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
<frozen codecs>:319: KeyboardInterrupt
(to show a full traceback on KeyboardInterrupt use --full-trace)
```
```console
__________________________ TestReadCSV.test_skiprows ___________________________
KeyboardInterrupt
The above exception was the direct cause of the following exception:
self = <test_read_csv.TestReadCSV object at 0x11c044ad0>
duckdb_cursor = <duckdb.duckdb.DuckDBPyConnection object at 0x12b14d170>
    def test_skiprows(self, duckdb_cursor):
        rel = duckdb_cursor.read_csv(TestFile('category.csv'), skiprows=1)
>       res = rel.fetchone()
E       RuntimeError: Query interrupted
tests/fast/api/test_read_csv.py:106: RuntimeError
```
