From: "K4rlosReyes" <K4rlosReyes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312package.metaflow: init at 2.13.9
Date: Tue, 11 Feb 2025 14:43:40 +0000
Message-ID: <380873.rc1950984153@nixpkgs.nixlore.dev>
In-Reply-To: <380873.rc1950967327@nixpkgs.nixlore.dev>
References: <380873@nixpkgs.nixlore.dev> <380873.rc1950967327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380873#discussion_r1950984153
X-GitHub-Login: K4rlosReyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pytest-xdist
> +    pytestCheckHook
> +    hypothesis
> +    setuptools
> +    numpy
> +  ];
> +
> +  # help with these

> Can you post a build log where they fail?
```
=========================== short test summary info ============================
FAILED test/unit/test_kubernetes.py::test_kubernetes_decorator_validate_kube_labels_fail[labels0] - metaflow.plugins.kubernetes.kube_utils.KubernetesException: Invalid value: ...
FAILED test/unit/test_kubernetes.py::test_kubernetes_decorator_validate_kube_labels_fail[labels3] - metaflow.plugins.kubernetes.kube_utils.KubernetesException: Invalid value: ...
FAILED test/unit/test_kubernetes.py::test_kubernetes_decorator_validate_kube_labels_fail[labels4] - metaflow.plugins.kubernetes.kube_utils.KubernetesException: Invalid value: ...
FAILED test/unit/test_kubernetes.py::test_kubernetes_decorator_validate_kube_labels_fail[labels1] - metaflow.plugins.kubernetes.kube_utils.KubernetesException: Invalid value: ...
FAILED test/unit/test_kubernetes.py::test_kubernetes_parse_keyvalue_list[items0-True] - metaflow.plugins.kubernetes.kube_utils.KubernetesException: Duplicate key f...
FAILED test/unit/test_kubernetes.py::test_kubernetes_decorator_validate_kube_labels_fail[labels2] - metaflow.plugins.kubernetes.kube_utils.KubernetesException: Invalid value: ...
FAILED test/unit/test_kubernetes.py::test_kubernetes_decorator_validate_kube_labels_fail[labels5] - metaflow.plugins.kubernetes.kube_utils.KubernetesException: Invalid value: ...
FAILED test/unit/test_kubernetes.py::test_kubernetes_parse_keyvalue_list[items1-True] - metaflow.plugins.kubernetes.kube_utils.KubernetesException: Unable to parse...
ERROR test/core/tests/card_component_refresh_test.py
ERROR test/core/tests/card_extension_test.py
ERROR test/core/tests/card_refresh_test.py
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
============ 8 failed, 22 passed, 287 warnings, 23 errors in 3.91s =============
error: builder for '/nix/store/d1p35h16dwkf4zy4aicwgw56gxmgdh7i-python3.12-metaflow-2.13.9.drv' failed with exit code 1;
       last 25 log lines:
       > FAILED test/unit/test_kubernetes.py::test_kubernetes_parse_keyvalue_list[items1-True] - metaflow.plugins.kubernetes.kube_utils.KubernetesException: Unable to parse...
       > ERROR test/core/tests/card_component_refresh_test.py
       > ERROR test/core/tests/card_extension_test.py
       > ERROR test/core/tests/card_refresh_test.py
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ERROR test/data/s3/test_s3.py - TypeError: expected str, bytes or os.PathLike object, not NoneType
       > ============ 8 failed, 22 passed, 287 warnings, 23 errors in 3.91s =============
```
Let me know if you want the full logs
