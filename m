From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.tensorflow
Date: Sun, 21 Apr 2024 20:27:15 +0000
Message-ID: <305827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305827
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
run in master branch
```console
nix-build -A python312Packages.tensorflow
```
Steps to reproduce the behavior:
1. build python312Packages.tensorflow

### Build log
```
Running phase: installCheckPhase
Traceback (most recent call last):
  File "<stdin>", line 2, in <module>
  File "/build/tensorflow-2.13.0-python/tensorflow/__init__.py", line 29, in <module>
    import distutils as _distutils
ModuleNotFoundError: No module named 'distutils'
error: builder for '/nix/store/mb5p1gbgn6mfzniwl1bn01dfx0ff264c-python3.12-tensorflow-2.13.0.drv' failed with exit code 1;
       last 25 log lines:
       > checking for references to /build/ in /nix/store/c8qf6y3xky3f5kriwg5mhgjf4m4lqqp0-python3.12-tensorflow-2.13.0-dist...
       > patching script interpreter paths in /nix/store/c8qf6y3xky3f5kriwg5mhgjf4m4lqqp0-python3.12-tensorflow-2.13.0-dist
       > Rewriting #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3/bin/python3.12 to #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3
       > wrapping `/nix/store/cih6kp0fx8wym91aqsmphggvp2zpsyn8-python3.12-tensorflow-2.13.0/bin/estimator_ckpt_converter'...
       > Rewriting #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3/bin/python3.12 to #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3
       > wrapping `/nix/store/cih6kp0fx8wym91aqsmphggvp2zpsyn8-python3.12-tensorflow-2.13.0/bin/toco'...
       > Rewriting #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3/bin/python3.12 to #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3
       > wrapping `/nix/store/cih6kp0fx8wym91aqsmphggvp2zpsyn8-python3.12-tensorflow-2.13.0/bin/tflite_convert'...
       > Rewriting #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3/bin/python3.12 to #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3
       > wrapping `/nix/store/cih6kp0fx8wym91aqsmphggvp2zpsyn8-python3.12-tensorflow-2.13.0/bin/saved_model_cli'...
       > Rewriting #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3/bin/python3.12 to #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3
       > wrapping `/nix/store/cih6kp0fx8wym91aqsmphggvp2zpsyn8-python3.12-tensorflow-2.13.0/bin/import_pb_to_tensorboard'...
       > Rewriting #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3/bin/python3.12 to #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3
       > wrapping `/nix/store/cih6kp0fx8wym91aqsmphggvp2zpsyn8-python3.12-tensorflow-2.13.0/bin/tf_upgrade_v2'...
       > Rewriting #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3/bin/python3.12 to #!/nix/store/m51f0kclg01xdc0mjxqs5cpyaxqbqhg5-python3-3.12.3
       > wrapping `/nix/store/cih6kp0fx8wym91aqsmphggvp2zpsyn8-python3.12-tensorflow-2.13.0/bin/toco_from_protos'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > fixupPhase completed in 1 minutes 17 seconds
       > Running phase: installCheckPhase
       > Traceback (most recent call last):
       >   File "<stdin>", line 2, in <module>
       >   File "/build/tensorflow-2.13.0-python/tensorflow/__init__.py", line 29, in <module>
       >     import distutils as _distutils
       > ModuleNotFoundError: No module named 'distutils'
       For full logs, run 'nix log /nix/store/mb5p1gbgn6mfzniwl1bn01dfx0ff264c-python3.12-tensorflow-2.13.0.drv'.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@abbradar

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305827
