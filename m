From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] duckdb,python311Packages.duckdb: aarch64-darwin tests runs DO NOT MERGE
Date: Fri, 16 Feb 2024 03:06:56 +0000
Message-ID: <289199.c1947688141@nixpkgs.nixlore.dev>
In-Reply-To: <289199@nixpkgs.nixlore.dev>
References: <289199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289199#issuecomment-1947688141
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin python unit tests [fail](https://logs.ofborg.org/?key=nixos/nixpkgs.289199&attempt_id=6a97c3fc-a9f4-4b67-8eed-55f034d395a7)

this is similar to failure seen in https://github.com/NixOS/nixpkgs/pull/288913 so not unique to 0.10.0

```console
tests/fast/api/test_query_interrupt.py .                                 [ 49%]
[429/615] Building CXX object extension/tpcds/CMakeFiles/tpcds_loadable_extension.dir/tpcds_extension.cpp.o
tests/fast/api/test_read_csv.py .......
=============================== warnings summary ===============================
tests/fast/api/test_read_csv.py::TestReadCSV::test_delimiter
  /nix/store/14a99rbrb350d4zp49ds09isyssm5ksm-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:262: PluggyTeardownRaisedWarning: A plugin raised an exception during an old-style hookwrapper teardown.
  Plugin: capturemanager, Hook: pytest_runtest_teardown
  KeyboardInterrupt: 
  For more information see https://pluggy.readthedocs.io/en/stable/api_reference.html#pluggy.PluggyTeardownRaisedWarning
    lambda: ihook(item=item, **kwds), when=when, reraise=reraise
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! KeyboardInterrupt !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
/nix/store/14a99rbrb350d4zp49ds09isyssm5ksm-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/capture.py:570: KeyboardInterrupt
(to show a full traceback on KeyboardInterrupt use --full-trace)
```
