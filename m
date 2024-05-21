From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Tue, 21 May 2024 20:08:52 +0000
Message-ID: <312985.c2123360480@nixpkgs.nixlore.dev>
In-Reply-To: <312985@nixpkgs.nixlore.dev>
References: <312985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312985#issuecomment-2123360480
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we've still got some failing packages:

```
error: builder for '/nix/store/lz8pqbjvxqr8zg0hrd5csxk8jf82p6qf-python3.11-tf2onnx-1.16.1.drv' failed with exit code 1;
       last 10 log lines:
       >       ...depending on: /nix/store/mynnxnc1zg25pmwc1vk9p0jrd32x9v8i-python3.11-protobuf-4.21.12
       >   protobuf 4.21.12 (/nix/store/mynnxnc1zg25pmwc1vk9p0jrd32x9v8i-python3.11-protobuf-4.21.12)
       >     dependency chain:
       >       this derivation: /nix/store/3mfnf6q0gaivcv1g0s49q0sjqh4ni4sa-python3.11-tf2onnx-1.16.1
       >       ...depending on: /nix/store/wwqnfyxhhirj2iw7mcah7lqqcdkxfd8f-python3.11-tensorflow-2.13.0
       >       ...depending on: /nix/store/il00knspd7ri9g7my06340azqraf1izv-python3.11-tensorboard-2.16.2
       >       ...depending on: /nix/store/ihlg8qms8hnv3n79y0bxhsrcdlhznr1l-python3.11-tensorboard_plugin_profile-2.11.1
       >       ...depending on: /nix/store/mynnxnc1zg25pmwc1vk9p0jrd32x9v8i-python3.11-protobuf-4.21.12
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/lz8pqbjvxqr8zg0hrd5csxk8jf82p6qf-python3.11-tf2onnx-1.16.1.drv'.
error: builder for '/nix/store/syqfm14jm164gsq04kpraabn9sb1h278-python3.11-trfl-1.2.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/wwqnfyxhhirj2iw7mcah7lqqcdkxfd8f-python3.11-tensorflow-2.13.0/lib/python3.11/site-packages/tensorflow/python/util/lazy_loader.py", line 58, in __getattr__
       >     module = self._load()
       >              ^^^^^^^^^^^^
       >   File "/nix/store/wwqnfyxhhirj2iw7mcah7lqqcdkxfd8f-python3.11-tensorflow-2.13.0/lib/python3.11/site-packages/tensorflow/python/util/lazy_loader.py", line 41, in _load
       >     module = importlib.import_module(self.__name__)
       >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/k3701zl6gmx3la7y4dnflcvf3xfy88kh-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > ModuleNotFoundError: No module named 'keras.api._v2'
       For full logs, run 'nix log /nix/store/syqfm14jm164gsq04kpraabn9sb1h278-python3.11-trfl-1.2.0.drv'.
error: builder for '/nix/store/r5vs712g46pymycqvjxr6yq8j5zjzarc-python3.11-mhcflurry-2.1.0.drv' failed with exit code 2;
       last 10 log lines:
       > ERROR test/test_random_negative_peptides.py
       > ERROR test/test_regression_target.py
       > ERROR test/test_released_predictors_on_hpv_dataset.py
       > ERROR test/test_speed.py
       > ERROR test/test_train_and_related_commands.py
       > ERROR test/test_train_pan_allele_models_command.py
       > ERROR test/test_train_processing_models_command.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 24 errors during collection !!!!!!!!!!!!!!!!!!!
       > ================ 1 deselected, 7 warnings, 24 errors in 24.12s =================
       > /nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/r5vs712g46pymycqvjxr6yq8j5zjzarc-python3.11-mhcflurry-2.1.0.drv'.
error: builder for '/nix/store/75a7w4n7n975sysidyf92ijd1sa2c96c-python3.11-cleanlab-2.6.1.drv' failed with exit code 2;
       last 10 log lines:
       > ../../nix/store/wwqnfyxhhirj2iw7mcah7lqqcdkxfd8f-python3.11-tensorflow-2.13.0/lib/python3.11/site-packages/tensorflow/python/debug/cli/debugger_cli_common.py:19
       >   /nix/store/wwqnfyxhhirj2iw7mcah7lqqcdkxfd8f-python3.11-tensorflow-2.13.0/lib/python3.11/site-packages/tensorflow/python/debug/cli/debugger_cli_common.py:19: DeprecationWarning: module 'sre_constants' is deprecated
       >     import sre_constants
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/test_frameworks.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ================= 1 deselected, 3 warnings, 1 error in 49.88s ==================
       > /nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/75a7w4n7n975sysidyf92ijd1sa2c96c-python3.11-cleanlab-2.6.1.drv'.
error: builder for '/nix/store/531pq4bgl1h46zqz1qa52fdmiqkmkw92-python3.11-bambi-0.13.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_built_models.py::test_ordinal_families[sratio-logit] - TypeError: 'NoneType' object cannot be interpreted as an integer
       > FAILED tests/test_built_models.py::test_ordinal_families[sratio-probit] - TypeError: 'NoneType' object cannot be interpreted as an integer
       > FAILED tests/test_built_models.py::test_ordinal_families[sratio-cloglog] - TypeError: 'NoneType' object cannot be interpreted as an integer
       > FAILED tests/test_model_construction.py::test_categorical_term - ValueError: Size length is incompatible with batched dimensions of paramete...
       > FAILED tests/test_model_construction.py::test_1d_group_specific - ValueError: Size length is incompatible with batched dimensions of paramete...
       > = 5 failed, 145 passed, 2 skipped, 99 deselected, 207 warnings in 1897.64s (0:31:37) =
       > /nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/531pq4bgl1h46zqz1qa52fdmiqkmkw92-python3.11-bambi-0.13.0.drv'.
```

[log-lz8pqbjvxqr8zg0hrd5csxk8jf82p6qf-python3.11-tf2onnx-1.16.1.drv.log](https://github.com/NixOS/nixpkgs/files/15395011/log-lz8pqbjvxqr8zg0hrd5csxk8jf82p6qf-python3.11-tf2onnx-1.16.1.drv.log)
[log-syqfm14jm164gsq04kpraabn9sb1h278-python3.11-trfl-1.2.0.drv.log](https://github.com/NixOS/nixpkgs/files/15395012/log-syqfm14jm164gsq04kpraabn9sb1h278-python3.11-trfl-1.2.0.drv.log)
[log-r5vs712g46pymycqvjxr6yq8j5zjzarc-python3.11-mhcflurry-2.1.0.drv.log](https://github.com/NixOS/nixpkgs/files/15395013/log-r5vs712g46pymycqvjxr6yq8j5zjzarc-python3.11-mhcflurry-2.1.0.drv.log)
[log-75a7w4n7n975sysidyf92ijd1sa2c96c-python3.11-cleanlab-2.6.1.drv.log](https://github.com/NixOS/nixpkgs/files/15395014/log-75a7w4n7n975sysidyf92ijd1sa2c96c-python3.11-cleanlab-2.6.1.drv.log)
[log-531pq4bgl1h46zqz1qa52fdmiqkmkw92-python3.11-bambi-0.13.0.drv.log](https://github.com/NixOS/nixpkgs/files/15395015/log-531pq4bgl1h46zqz1qa52fdmiqkmkw92-python3.11-bambi-0.13.0.drv.log)
