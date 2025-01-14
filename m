From: "dsalaza4" <dsalaza4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: codecov-cli: fails to launch on aarch64-linux
Date: Tue, 14 Jan 2025 00:52:00 +0000
Message-ID: <373594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373594
X-GitHub-Login: dsalaza4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

https://github.com/NixOS/nixpkgs/commit/d377d2b0a509cf67c5005053516b668e19ebd7bb

### Describe the bug

It looks like a test for test-results-parser fails:

```
============================= test session starts ==============================
platform linux -- Python 3.12.7, pytest-8.3.3, pluggy-1.5.0
rootdir: /tmp/nix-build-python3.12-test-results-parser-0.5.1.drv-0/test_results_parser-0.5.1
configfile: pyproject.toml
collected 13 items                                                             
tests/test_failure_message.py ......                                     [ 46%]
tests/test_junit.py .......                                              [100%]
=============================== warnings summary ===============================
tests/test_failure_message.py:5
  /tmp/nix-build-python3.12-test-results-parser-0.5.1.drv-0/test_results_parser-0.5.1/tests/test_failure_message.py:5: PytestCollectionWarning: cannot collect test class 'TestRunsPayload' because it has a __init__ constructor (from: tests/test_failure_message.py)
    @dataclass
.:0
  :0: PytestCollectionWarning: cannot collect test class 'Testrun' because it has a __new__ constructor (from: tests/test_junit.py)
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
======================== 13 passed, 2 warnings in 0.06s ========================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
error: home directory '/homeless-shelter' exists; please remove it to assure purity of builds without sandboxing
```

### Steps to reproduce

Try to install `codecov-cli` on a `aarch64_linux` machine.

### Expected behaviour

Binary should install properly

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

_No response_

### System metadata

Not available via docker container

### Notify maintainers

@veehaitc
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373594
