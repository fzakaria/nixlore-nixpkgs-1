From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.conda: Error while loading conda entry point: conda-libmamba-solver (No module named 'libmambapy')
Date: Wed, 09 Jul 2025 18:47:32 +0000
Message-ID: <423863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423863
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to perform any `conda` operation, I get the following error:
```
Error while loading conda entry point: conda-libmamba-solver (No module named 'libmambapy')
```
followed by this crash:
```
Traceback (most recent call last):
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/exception_handler.py", line 18, in __call__
    return func(*args, **kwargs)
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/cli/main.py", line 55, in main_subshell
    init_loggers()
    ~~~~~~~~~~~~^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/cli/main.py", line 14, in init_loggers
    initialize_logging()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/gateways/logging.py", line 144, in initialize_logging
    set_conda_log_level()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/gateways/logging.py", line 191, in set_conda_log_level
    attach_stderr_handler(level=level, logger_name="conda", filters=[TokenURLFilter()])
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/common/io.py", line 357, in attach_stderr_handler
    with _logger_lock():
         ~~~~~~~~~~~~^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/common/io.py", line 270, in _logger_lock
    logging._acquireLock()
    ^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'logging' has no attribute '_acquireLock'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/bin/.conda-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/cli/main_pip.py", line 29, in main
    return main(*args, **kwargs)
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/cli/main.py", line 105, in main
    return conda_exception_handler(main, *args, **kwargs)
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/exception_handler.py", line 386, in conda_exception_handler
    return_value = exception_handler(func, *args, **kwargs)
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/exception_handler.py", line 21, in __call__
    return self.handle_exception(exc_val, exc_tb)
           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/exception_handler.py", line 75, in handle_exception
    return self.handle_unexpected_exception(exc_val, exc_tb)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/exception_handler.py", line 88, in handle_unexpected_exception
    self.print_unexpected_error_report(error_report)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/exception_handler.py", line 188, in print_unexpected_error_report
    self.write_out(*message_builder)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/exception_handler.py", line 28, in write_out
    init_loggers()
    ~~~~~~~~~~~~^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/cli/main.py", line 14, in init_loggers
    initialize_logging()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/gateways/logging.py", line 144, in initialize_logging
    set_conda_log_level()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/gateways/logging.py", line 191, in set_conda_log_level
    attach_stderr_handler(level=level, logger_name="conda", filters=[TokenURLFilter()])
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/common/io.py", line 357, in attach_stderr_handler
    with _logger_lock():
         ~~~~~~~~~~~~^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/llbpl659xs0048n8407md8pig0dzhkjm-python3.13-conda-25.1.0/lib/python3.13/site-packages/conda/common/io.py", line 270, in _logger_lock
    logging._acquireLock()
    ^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'logging' has no attribute '_acquireLock'
```
### Steps to reproduce
```
nix-shell -p python313Packages.conda
# (in shell)
conda config --add channels defaults
```
### Expected behaviour

No crash, no errors

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`

### Notify maintainers

@EricTheMagician

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423863
