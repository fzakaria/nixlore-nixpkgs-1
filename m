From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk: runtime crash on x86_64-linux
Date: Wed, 29 Jan 2025 17:25:30 +0000
Message-ID: <377778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377778
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Actually, `gcloud` fails to load at runtime.
It just complains about an `AttributeError: module 'cryptography.hazmat.backends' has no attribute 'default_backend'`.

It also fail to build when adding additional components with the same error.

### Steps to reproduce

- `nix shell nixpkgs#google-cloud-sdk`
- gcloud

### Expected behaviour

working and building with additional components

### Screenshots

_No response_

### Relevant log output
```console
gcloud
ERROR: gcloud failed to load. This usually indicates corruption in your gcloud installation or problems with your Python interpreter.

Please verify that the following is the path to a working Python 3.8-3.13 executable:
    /nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/bin/python

If it is not, please set the CLOUDSDK_PYTHON environment variable to point to a working Python executable.

If you are still experiencing problems, please reinstall the Google Cloud CLI using the instructions here:
    https://cloud.google.com/sdk/docs/install


Traceback (most recent call last):
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/gcloud.py", line 110, in gcloud_exception_handler
    yield
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/gcloud.py", line 187, in main
    gcloud_main = _import_gcloud_main()
                  ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/gcloud.py", line 90, in _import_gcloud_main
    import googlecloudsdk.gcloud_main
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/googlecloudsdk/gcloud_main.py", line 42, in <module>
    from googlecloudsdk.core.credentials import creds_context_managers
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/googlecloudsdk/core/credentials/creds_context_managers.py", line 29, in <module>
    from googlecloudsdk.core.credentials import store
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/googlecloudsdk/core/credentials/store.py", line 34, in <module>
    from googlecloudsdk.api_lib.auth import external_account as auth_external_account
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/googlecloudsdk/api_lib/auth/external_account.py", line 24, in <module>
    from googlecloudsdk.core.credentials import creds as c_creds
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/googlecloudsdk/core/credentials/creds.py", line 33, in <module>
    from google.auth import compute_engine as google_auth_compute_engine
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/third_party/google/auth/compute_engine/__init__.py", line 18, in <module>
    from google.auth.compute_engine.credentials import Credentials
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/third_party/google/auth/compute_engine/credentials.py", line 27, in <module>
    from google.auth import iam
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/third_party/google/auth/iam.py", line 29, in <module>
    from google.auth import crypt
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/third_party/google/auth/crypt/__init__.py", line 41, in <module>
    from google.auth.crypt import rsa
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/third_party/google/auth/crypt/rsa.py", line 20, in <module>
    from google.auth.crypt import _cryptography_rsa
  File "/nix/store/xhfw6qv0r97pp6js1jps1cyk1b0yf6fg-google-cloud-sdk-506.0.0/google-cloud-sdk/lib/third_party/google/auth/crypt/_cryptography_rsa.py", line 33, in <module>
    _BACKEND = backends.default_backend()
               ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'cryptography.hazmat.backends' has no attribute 'default_backend'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`

### Notify maintainers

@iAmMrinal0
@marcusramberg
@pradyuman
@stephenmw
@zimbatm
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377778
