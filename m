From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Thu, 24 Oct 2024 07:20:00 +0000
Message-ID: <350654.c2434491169@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2434491169
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess they were just flaky. They worked on a second attempt.

EDIT: yeah, this is an execution timeout. 2 seconds is probably a bit too low on a build machine:
```
python3.12-pytest-examples> __________________________________ test_ruff ___________________________________
python3.12-pytest-examples>     def test_ruff():
python3.12-pytest-examples>         example = CodeExample.create(long_function)
python3.12-pytest-examples> >       ruff_check(example, ExamplesConfig())
python3.12-pytest-examples> tests/test_lint.py:12:
python3.12-pytest-examples> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.12-pytest-examples> pytest_examples/lint.py:53: in ruff_check
python3.12-pytest-examples>     stdout, stderr = p.communicate(example.source, timeout=2)
python3.12-pytest-examples> /nix/store/d30gb7nm3bnd58a5c3gwnmxywzbls69v-python3-3.12.6/lib/python3.12/subprocess.py:1209: in communicate
python3.12-pytest-examples>     stdout, stderr = self._communicate(input, endtime, timeout)
python3.12-pytest-examples> /nix/store/d30gb7nm3bnd58a5c3gwnmxywzbls69v-python3-3.12.6/lib/python3.12/subprocess.py:2116: in _communicate
python3.12-pytest-examples>     self._check_timeout(endtime, orig_timeout, stdout, stderr)
python3.12-pytest-examples> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.12-pytest-examples> self = <Popen: returncode: None args: ('/nix/store/il9zkd76yw8xdq1ia09napdkqardh7gk...>
python3.12-pytest-examples> endtime = 10337582.260311596, orig_timeout = 2, stdout_seq = [], stderr_seq = []
python3.12-pytest-examples> skip_check_and_raise = False
python3.12-pytest-examples>     def _check_timeout(self, endtime, orig_timeout, stdout_seq, stderr_seq,
python3.12-pytest-examples>                        skip_check_and_raise=False):
python3.12-pytest-examples>         """Convenience for checking if a timeout has expired."""
python3.12-pytest-examples>         if endtime is None:
python3.12-pytest-examples>             return
python3.12-pytest-examples>         if skip_check_and_raise or _time() > endtime:
python3.12-pytest-examples> >           raise TimeoutExpired(
python3.12-pytest-examples>                     self.args, orig_timeout,
python3.12-pytest-examples>                     output=b''.join(stdout_seq) if stdout_seq else None,
python3.12-pytest-examples>                     stderr=b''.join(stderr_seq) if stderr_seq else None)
python3.12-pytest-examples> E           subprocess.TimeoutExpired: Command '('/nix/store/il9zkd76yw8xdq1ia09napdkqardh7gk-ruff-0.7.0/bin/ruff', 'check', '-', '--target-version=py37', '--ignore=E501')' timed out after 2 seconds
python3.12-pytest-examples> /nix/store/d30gb7nm3bnd58a5c3gwnmxywzbls69v-python3-3.12.6/lib/python3.12/subprocess.py:1253: TimeoutExpired
```
