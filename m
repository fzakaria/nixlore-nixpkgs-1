From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codespell: 2.2.6 -> 2.3.0
Date: Sun, 23 Jun 2024 12:41:44 +0000
Message-ID: <321955.c2184974158@nixpkgs.nixlore.dev>
In-Reply-To: <321955@nixpkgs.nixlore.dev>
References: <321955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321955#issuecomment-2184974158
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 : It does somehow not built yet: 

```shell
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.9, pytest-8.1.1, pluggy-1.4.0
rootdir: /build/source
configfile: pyproject.toml
plugins: dependency-0.6.0
collecting ... ^Mcollected 113 items / 8 deselected / 105 selected             >

codespell_lib/tests/test_basic.py ...................................... [ 36%]
...................F                                                     [ 55%]
codespell_lib/tests/test_dictionary.py ................................. [ 86%]
..............                                                           [100%]

=================================== FAILURES ===================================
__________________________________ test_stdin __________________________________
codespell_lib/tests/test_basic.py:1367: in test_stdin
    assert run_codespell_stdin(
codespell_lib/tests/test_basic.py:1342: in run_codespell_stdin
    proc = subprocess.run(
/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/python3.11/subpr>
    with Popen(*popenargs, **kwargs) as process:
/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/python3.11/subpr>
    self._execute_child(args, executable, preexec_fn, close_fds,
/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/python3.11/subpr>
    raise child_exception_type(errno_num, err_msg, err_filename)
E   FileNotFoundError: [Errno 2] No such file or directory: 'codespell'
------------- generated xml file: /build/source/junit-results.xml --------------
================= 1 failed, 104 passed, 8 deselected in 16.15s =================
```

It does not find `codespell` is kind of weird?
